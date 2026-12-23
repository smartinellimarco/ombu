// https://www.swi-prolog.org/pldoc/man?section=syntax
// https://www.swi-prolog.org/pldoc/man?section=operators

// The operators of ISO, SWI and the constraint libraries, with their priority. A program can define others:
// an unknown one that is between two terms goes as `=`.
const INFIX = [
  [1100, "right", ";", "|"],
  [1050, "right", "->", "*->"],
  [990, "right", ":="],
  [760, "left", "#<==>"],
  [750, "right", "#==>", "#<=="],
  [740, "left", "#\\/"],
  [720, "left", "#/\\"],
  [700, "right", "as", "in", "ins", "is", "="],
  [600, "right", "::"],
  [500, "left", "+", "-", "/\\", "\\/", "xor"],
  [450, "left", ".."],
  [400, "left", "*", "/", "//", "<<", ">>", "div", "divmod", "mod", "rdiv", "rem", "tdiv"],
  [200, "right", "**", "^", ":"],
  [100, "left", "||"],
];

const DECLARATIONS = [
  "attribute",
  "block",
  "coinductive",
  "discontiguous",
  "dynamic",
  "html_meta",
  "initialization",
  "meta_predicate",
  "module_transparent",
  "multifile",
  "non_counted_backtracking",
  "persistent",
  "public",
  "record",
  "table",
  "thread_initialization",
  "thread_local",
  "volatile",
];

const NECKS = [":-", "-->", "=>", "==>"];

const NAMES = [
  ...new Set([...INFIX.flatMap(([_priority, _side, ...signs]) => signs), ...DECLARATIONS, ...NECKS, "\\+", "?-", "tnot"]),
];

// The lower the priority of an operator, the tighter it is.
const tightness = (priority) => 1201 - priority;

const operator = ($, signs) => field("operator", alias(choice(...signs), $.operator));

const pair = ($, term, signs) => seq(field("left", term), operator($, signs), field("right", term));

// A name is one only when it can't be anything else: `dynamic foo`
const infix = ($, term) =>
  choice(
    ...INFIX.map(([priority, side, ...signs]) => prec[side](tightness(priority), pair($, term, signs))),
    prec.right(tightness(700), pair($, term, [$._signs])),
    prec.dynamic(-1, prec.right(tightness(700), pair($, term, [$._name]))),
  );

const prefix = ($, term) =>
  choice(
    ...[
      [1200, $._goal_sign],
      [1150, $._declaration_word],
      [900, $._negation],
      [200, $._sign],
    ].map(([priority, sign]) =>
      prec.right(
        tightness(priority),
        seq(field("operator", alias(sign, $.operator)), field("operand", term)),
      ),
    ),
  );

// A `%` in it starts no comment.
const quoted = ($, quote, content) =>
  seq(
    quote,
    repeat(
      choice(
        token.immediate(prec(2, content)),
        $.escape_sequence,
        alias(token.immediate(prec(1, quote + quote)), $.escape_sequence),
      ),
    ),
    token.immediate(prec(1, quote)),
  );

const rule = ($, term) =>
  prec.right(
    tightness(1200),
    seq(field("head", term), alias(choice(...NECKS), $.neck), field("body", term)),
  );

module.exports = grammar({
  name: "prolog",

  externals: $ => [$._end, $._recovering],

  extras: $ => [/\s/, $.comment],

  // `-` of `- 1` and of `[-, +]`
  conflicts: $ => [
    [$._operator_atom, $._goal_sign],
    [$._operator_atom, $._declaration_word],
    [$._operator_atom, $._negation],
    [$._operator_atom, $._sign],
  ],

  rules: {
    source_file: $ => seq(optional($.shebang), repeat(choice($.clause, $.directive))),

    shebang: _ => /#!.*/,

    clause: $ => seq($._term, alias($._end, ".")),

    directive: $ => prec(2, seq(alias(choice(":-", "?-"), $.neck), $._term, alias($._end, "."))),

    _term: $ => choice($._primary, $.conjunction, $.infix, $.prefix, $.rule),

    rule: $ => rule($, $._term),

    conjunction: $ => prec.right(tightness(1000), seq($._term, ",", $._term)),

    infix: $ => infix($, $._term),

    prefix: $ => prefix($, $._term),

    _goal_sign: _ => choice(":-", "?-"),

    _declaration_word: _ => choice(...DECLARATIONS),

    _negation: _ => choice("\\+", "tnot"),

    _sign: $ => choice("+", "-", "*", "/", "//", $._signs),

    // The ones that a `,` separates
    _item: $ =>
      choice($._primary, alias($._item_infix, $.infix), alias($._item_prefix, $.prefix), alias($._item_rule, $.rule)),

    _item_rule: $ => rule($, $._item),

    _item_infix: $ => infix($, $._item),

    _item_prefix: $ => prefix($, $._item),

    _primary: $ =>
      choice(
        $._atom,
        $.braces,
        $.character,
        $.compound,
        $.dict,
        $.float,
        $.integer,
        $.list,
        $.member,
        $.parenthesized,
        $.string,
        $.variable,
      ),

    parenthesized: $ => seq("(", $._term, ")"),

    compound: $ => seq(field("function", choice($._atom, $.variable)), field("arguments", $.arguments)),

    arguments: $ => seq(token.immediate("("), optional(separated($)), ")"),

    list: $ => seq("[", optional(seq($.items, optional(seq("|", $._item)))), "]"),

    braces: $ => seq("{", optional($._term), "}"),

    dict: $ => seq(field("tag", choice($._atom, $.variable)), token.immediate("{"), optional($.items), "}"),

    // The `|` after them is of the list: `[A | B]`
    items: $ => {
      const tight = tightness(1100) + 1;

      return prec(tight, seq($._item, repeat(prec(tight, seq(",", $._item)))));
    },

    // Dict.key
    member: $ =>
      prec.left(
        tightness(0),
        seq($._primary, token.immediate("."), choice($._atom, $.compound, $.integer, $.variable)),
      ),

    // Tokens
    _atom: $ => choice($.atom, alias($._operator_atom, $.atom), alias($._quoted_atom, $.atom)),

    atom: $ => choice($._name, "!", "[]", "{}"),

    _name: _ => /[\p{Ll}\p{Lo}][\p{L}\p{N}_]*/,

    // An operator alone is an atom.
    _operator_atom: $ => choice(...NAMES, $._signs),

    _signs: _ => /[#$&*+\-./:<=>?@\\^~]+/,

    _quoted_atom: $ => quoted($, "'", /[^'\\]+/),

    variable: _ => /[\p{Lu}_][\p{L}\p{N}_]*/,

    string: $ => choice(quoted($, '"', /[^"\\]+/), quoted($, "`", /[^`\\]+/)),

    escape_sequence: _ =>
      token.immediate(/\\(x[0-9a-fA-F]+\\?|[0-7]+\\?|u[0-9a-fA-F]{4}|U[0-9a-fA-F]{8}|\r?\n|.)/),

    // 0'a
    character: _ => /0'(\\(x[0-9a-fA-F]+\\?|[0-7]+\\?|.)|''|[^\\])/,

    integer: _ => /\d+(_\d+)*(r\d+)?|\d+( \d{3})+|\d+'[0-9a-zA-Z]+|0x[0-9a-fA-F]+|0o[0-7]+|0b[01]+/,

    float: _ => /\d+(_\d+)*\.\d+([eE][+-]?\d+|Inf|NaN)?|\d+[eE][+-]?\d+/,

    comment: _ => token(prec(1, choice(/%.*/, /\/\*([^*]|\*+[^*/])*\*+\//))),
  },
});

function separated($) {
  return seq($._item, repeat(seq(",", $._item)));
}
