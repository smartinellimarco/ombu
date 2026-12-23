// https://www.openpolicyagent.org/docs/policy-reference#grammar
//
// A query has a literal per line, or separated by `;`. No line break is needed to tell them apart: an
// expression never has another one beside it, and the `[` and the `(` of `a[b]` and `a(b)` have no blank before.

const PREC = {
  or: 1,
  and: 2,
  not: 3,
  assign: 4,
  in: 5,
  compare: 6,
  union: 7,
  intersection: 8,
  sum: 9,
  product: 10,
  minus: 11,
  part: 12,
};

const INFIX = [
  [PREC.assign, ":=", "="],
  [PREC.in, "in"],
  [PREC.compare, "==", "!=", "<", "<=", ">", ">="],
  [PREC.intersection, "&"],
  [PREC.sum, "+", "-"],
  [PREC.product, "*", "/", "%"],
];

const UNION = [PREC.union, "|"];

const infix = (term, levels) =>
  choice(
    ...levels.map(([precedence, ...signs]) =>
      prec.left(
        precedence,
        seq(field("left", term), field("operator", choice(...signs)), field("right", term)),
      ),
    ),
  );

const separated = (rule) => seq(rule, repeat(seq(",", rule)), optional(","));

const name = ($) => alias(token.immediate(/[A-Za-z_]\w*/), $.var);

module.exports = grammar({
  name: "rego",

  extras: $ => [/\s/, $.comment],

  word: $ => $.var,

  // `if { a }` is a query, and could be a set.
  conflicts: $ => [
    [$._expression, $._item],
  ],

  rules: {
    source_file: $ => repeat(choice($.package, $.import, $.rule)),

    package: $ => seq("package", $._path),

    import: $ => seq("import", $._path, optional(seq("as", field("alias", $.var)))),

    rule: $ =>
      prec.right(seq(optional("default"), $.rule_head, optional($._body), repeat($.else))),

    // a.b["c"], where nothing is called
    _path: $ => choice(alias($._path_index, $.index), alias($._path_member, $.member), $.var),

    _path_index: $ => seq($._path, token.immediate("["), $._expression, "]"),

    _path_member: $ => seq($._path, token.immediate("."), field("name", name($))),

    // f(x) := y
    // xs contains x
    rule_head: $ =>
      seq(
        field("name", $._path),
        optional(field("parameters", alias($.arguments, $.parameters))),
        optional(choice($._value, seq("contains", field("element", $._expression)))),
      ),

    _value: $ => seq(field("operator", choice(":=", "=")), field("value", $._expression)),

    _body: $ =>
      prec.right(choice(seq("if", field("body", $._literal)), repeat1(field("body", $.block)))),

    else: $ => prec.right(seq("else", choice($._body, seq($._value, optional($._body))))),

    block: $ => prec.dynamic(1, seq("{", $.query, "}")),

    query: $ => repeat1(seq($._literal, optional(";"))),

    _literal: $ => choice($._condition, $.with),

    // allow with input.user as "a"
    with: $ =>
      prec.right(seq($._condition, repeat1(seq("with", field("target", $._expression), "as", field("value", $._expression))))),

    _condition: $ => choice($._operand, $.every, $.membership, $.some),

    // a or { b; c }
    _operand: $ => choice($._expression, $.block, $.not, alias($._logic, $.infix)),

    _logic: $ =>
      choice(
        prec.left(PREC.or, seq(field("left", $._operand), field("operator", "or"), field("right", $._operand))),
        prec.left(PREC.and, seq(field("left", $._operand), field("operator", "and"), field("right", $._operand))),
      ),

    not: $ => prec(PREC.not, seq("not", choice($._operand, $.membership))),

    // some x, some key, value in object
    some: $ => prec.right(seq("some", $._expression, repeat(seq(",", $._expression)))),

    // key, value in object
    membership: $ => seq(field("key", $._expression), ",", field("value", $._expression)),

    every: $ =>
      seq(
        "every",
        field("item", $.var),
        optional(seq(",", field("item", $.var))),
        "in",
        field("domain", $._expression),
        field("body", $.block),
      ),

    // Expressions
    _expression: $ => choice($._primary, $.infix, $.minus),

    infix: $ => infix($._expression, [...INFIX, UNION]),

    minus: $ => prec(PREC.minus, seq("-", $._expression)),

    // The ones of a list, where the `|` is of a comprehension
    _item: $ => choice($._primary, alias($._item_infix, $.infix), alias($._item_minus, $.minus)),

    _item_infix: $ => infix($._item, INFIX),

    _item_minus: $ => prec(PREC.minus, seq("-", $._item)),

    _primary: $ =>
      choice(
        $.array,
        $.boolean,
        $.call,
        $.comprehension,
        $.index,
        $.member,
        $.null,
        $.number,
        $.object,
        $.parenthesized,
        $.raw_string,
        $.set,
        $.string,
        $.var,
      ),


    member: $ => prec(PREC.part, seq($._primary, token.immediate("."), field("name", name($)))),

    index: $ => prec(PREC.part, seq($._primary, token.immediate("["), $._expression, "]")),

    call: $ =>
      prec(PREC.part, seq(field("function", choice($.member, $.var)), field("arguments", $.arguments))),

    arguments: $ => seq(token.immediate("("), optional(separated($._expression)), ")"),

    parenthesized: $ => seq("(", $._literal, ")"),

    array: $ => seq("[", optional(separated($._item)), "]"),

    set: $ => seq("{", separated($._item), "}"),

    object: $ => seq("{", optional(separated($.pair)), "}"),

    pair: $ => seq(field("key", $._item), ":", field("value", $._item)),

    // [x | some x in xs]
    comprehension: $ =>
      choice(
        seq("[", field("element", $._item), "|", field("body", $.query), "]"),
        seq("{", field("element", choice($._item, $.pair)), "|", field("body", $.query), "}"),
      ),

    // Tokens
    var: _ => /[A-Za-z_]\w*/,

    boolean: _ => choice("false", "true"),

    null: _ => "null",

    number: _ => /(\d+(\.\d+)?|\.\d+)([eE][+-]?\d+)?/,

    // "a", $"a{b}"
    string: $ =>
      choice(
        seq('"', repeat(choice($._content, $.escape_sequence)), token.immediate('"')),
        seq(
          '$"',
          repeat(
            choice(
              alias(token.immediate(prec(1, /[^"\\{\n]+/)), $.string_content),
              $.escape_sequence,
              $.interpolation,
            ),
          ),
          token.immediate('"'),
        ),
      ),

    _content: $ => alias(token.immediate(prec(1, /[^"\\\n]+/)), $.string_content),

    raw_string: $ =>
      choice(
        /`[^`]*`/,
        seq(
          "$`",
          repeat(
            choice(
              alias(token.immediate(prec(1, /[^`\\{]+/)), $.string_content),
              $.escape_sequence,
              $.interpolation,
            ),
          ),
          token.immediate("`"),
        ),
      ),

    escape_sequence: _ => token.immediate(prec(1, /\\(u[0-9a-fA-F]{4}|.)/)),

    interpolation: $ => seq(token.immediate("{"), $._expression, "}"),

    comment: _ => /#.*/,
  },
});
