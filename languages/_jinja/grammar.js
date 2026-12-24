// https://jinja.palletsprojects.com/en/stable/templates/, https://twig.symfony.com/doc/3.x/templates.html,
// https://mozilla.github.io/nunjucks/templating.html, https://keats.github.io/tera/docs/ and
// https://docs.djangoproject.com/en/stable/ref/templates/language/
//
// They are one language with some tags and operators more or less. A tag is its name and what goes after it, and the
// ones that have a body, which are the ones of `scanner.h` too, go on up to the first `{% end… %}`.

const PREC = {
  arrow: 0,
  ternary: 1,
  or: 2,
  and: 3,
  not: 4,
  bitwise: 5,
  comparison: 6,
  range: 7,
  additive: 8,
  concat: 9,
  multiplicative: 10,
  unary: 11,
  power: 12,
  test: 13,
  filter: 14,
  postfix: 15,
};

const BODIES = [
  "autoescape", "blocktrans", "blocktranslate", "cache", "component", "embed",
  "guard", "ifAsync", "ifchanged", "language", "localize", "localtime", "sandbox", "spaceless", "stopwatch", "switch",
  "timezone", "trans", "with",
];

const CLAUSES = ["case", "default", "elif", "else", "elseif", "elsif", "empty", "plural", "pluralize"];

const END = token(prec(1, /end\w+/));

// The filters and tests of Ansible: ansible.builtin.combine
const DOTTED = /[\p{L}_][\p{L}\p{N}_]*(\.[\p{L}_][\p{L}\p{N}_]*)*/;

const list1 = (rule, separator = ",") => seq(rule, repeat(seq(separator, rule)));
const list = rule => optional(seq(list1(rule), optional(",")));

// What a language has of its own:
//
// - `bodies`: when a tag that has a body in others has one here: `false`, never; `"string"`, if what goes after its name
//   is a string; `"no string"`, if it isn't.
// - `filter_argument`: what a filter has after a `:`.
// - `front_matter`: a file can start with a block between `---`.
// - `components`: the ones of Tera, `<button label="a" />`.
const jinja = ({ bodies = {}, filter_argument, front_matter = false, components = false } = {}) => {
  const name = ($, text) => field("name", alias(text, $.tag_name));
  const tag = ($, ...rules) => seq(alias($._tag_start, "{%"), ...rules, $._tag_end);
  const clause = ($, ...rules) => seq(alias($._clause_start, "{%"), ...rules, $._tag_end);

  // What a tag that opens a body has up to the one that ends it
  const with_body = ($, ...rules) =>
    seq(tag($, ...rules), field("body", optional($.block)), repeat(field("alternative", $.clause)), $._end);

  const having = when => BODIES.filter(it => bodies[it] === when);

  return {
    program: $ => seq(...(front_matter ? [optional($.front_matter)] : []), repeat($._node)),

    block: $ => repeat1($._node),

    _node: $ =>
      choice(
        $.text,
        $.output,
        $.comment,
        $.raw_statement,
        $.tag,
        $.if_statement,
        $.for_statement,
        $.set_statement,
        $.block_definition,
        $.macro_definition,
        $.call_statement,
        $.filter_statement,
        $.body_statement,
        ...(components ? [$.component_definition, $.component_statement] : []),
      ),

    comment: _ => token(seq("{#", /([^#]|#+[^#}])*#+/, "}")),

    output: $ => seq(choice("{{", "{{-", "{{+", "{{~"), optional($._expressions), choice("}}", "-}}", "+}}", "~}}")),

    _tag_end: _ => choice("%}", "-%}", "+%}", "~%}"),

    // Tags

    // Any that has no body: {% include "a" with b only %}, {% my_tag a b=c %}
    tag: $ =>
      choice(
        tag($, name($, $.identifier), repeat($._bit)),
        ...having("no string").map(it => prec(1, tag($, name($, it), $.string, repeat($._bit)))),
        ...having("string").map(it => tag($, name($, it), repeat($._bit))),
        // {% component "a" b=c / %}
        ...having("string").map(it =>
          prec(
            1,
            seq(
              alias($._tag_start, "{%"),
              name($, it),
              $.string,
              repeat($._bit),
              alias(token(seq("/", /[ \t]*/, "%}")), "%}"),
            ),
          ),
        ),
      ),

    _bit: $ => prec(-1, choice($._expression, $.argument, alias($._argument_of_a_tag, $.argument), ",")),

    // {% a b.c=d true=e %}
    _argument_of_a_tag: $ =>
      prec(1, seq(field("name", alias(choice($.member, $.boolean), $.argument_name)), "=", field("value", $._expression))),

    body_statement: $ =>
      choice(
        with_body($, choice(...[...having(undefined), ...having("no string")].map(it => name($, it))), repeat($._bit)),
        ...having("string").map(it => prec(1, with_body($, name($, it), $.string, repeat($._bit)))),
      ),

    clause: $ =>
      seq(clause($, choice(...CLAUSES.map(it => name($, it))), repeat($._bit)), field("body", optional($.block))),

    _end: $ => clause($, name($, END), optional($.block_name)),

    if_statement: $ => with_body($, name($, "if"), field("condition", $._expression)),

    // Those of Nunjucks end in {% endeach %} and {% endall %}
    for_statement: $ =>
      with_body(
        $,
        choice(name($, "for"), name($, "asyncAll"), name($, "asyncEach")),
        field("item", $._targets),
        "in",
        field("iterator", $._expressions),
        optional(prec(1, seq("if", field("condition", $._expression)))),
        optional(choice("recursive", "reversed")),
      ),

    _targets: $ => list1($._target),

    _target: $ => prec(1, choice($.identifier, $.member, $.subscript, $.tuple, $.list, $.dict, $.none)),

    set_statement: $ =>
      choice(
        tag($, $._set, "=", field("value", $._expressions)),
        with_body($, $._set, repeat(seq("|", $._filter))),
      ),

    _set: $ => seq(choice(name($, "set"), name($, "set_global")), field("variable", $._targets)),

    // {% block a %}, and the one of Twig with no body, {% block a "b" %}
    block_definition: $ =>
      choice(
        with_body($, name($, "block"), $.block_name, repeat(choice("scoped", "required"))),
        tag($, name($, "block"), $.block_name, field("value", $._expression)),
      ),

    // Django takes anything with no blanks
    block_name: _ => /[\p{L}_][\p{L}\p{N}_.-]*/,

    macro_definition: $ => with_body($, name($, "macro"), alias($.identifier, $.macro_name), $.parameters),

    parameters: $ => prec(1, seq("(", list($.parameter), ")")),

    parameter: $ =>
      prec(
        1,
        seq(
          optional(choice("*", "**", "...", "@")),
          field("name", $.identifier),
          optional(seq(":", components ? field("type", alias($.identifier, $.type)) : field("value", $._expression))),
          optional(seq("=", field("value", $._expression))),
        ),
      ),

    // {% call(user) list(users) %}
    call_statement: $ => with_body($, name($, "call"), optional($.parameters), $._expression),

    // The one of Twig is {% apply upper %}
    filter_statement: $ => with_body($, choice(name($, "filter"), name($, "apply")), list1($._filter, "|")),

    ...(components && {
      // {% component ui.button(label: string, @page, size = 1, ...rest) {"css": "a.css"} %}
      component_definition: $ =>
        seq(
          tag($, name($, "component"), $.component_name, $.parameters, field("metadata", optional($.dict))),
          field("body", optional($.block)),
          clause($, name($, END), optional($.component_name)),
        ),

      // {% <ui.card title> %}
      component_statement: $ =>
        seq(
          tag($, "<", $.component_name, repeat($._attribute), ">"),
          field("body", optional($.block)),
          clause($, "</", $.component_name, ">"),
        ),

      // {{ <ui.button label="a" size={1} {...rest} /> }}
      component: $ => seq("<", $.component_name, repeat($._attribute), "/>"),

      _attribute: $ => choice($.attribute, alias($._spread_attributes, $.spread)),

      _spread_attributes: $ => seq("{", "...", $._expression, "}"),

      attribute: $ =>
        seq(
          field("name", alias($.identifier, $.argument_name)),
          optional(seq("=", field("value", choice($.string, $._number, $.boolean, seq("{", $._expression, "}"))))),
        ),

      component_name: _ => DOTTED,
    }),

    // What these have is as it is
    raw_statement: $ =>
      seq(
        tag($, name($, choice("raw", "verbatim", "comment")), repeat($._bit)),
        field("body", optional($.raw_text)),
        clause($, name($, END), optional($.block_name)),
      ),

    // Expressions

    _expressions: $ => seq(list1($._expression), optional(",")),

    _expression: $ =>
      choice(
        $.identifier,
        $._number,
        $.string,
        $.regex,
        $.boolean,
        $.none,
        $.list,
        $.dict,
        $.tuple,
        $.parenthesized_expression,
        $.member,
        $.subscript,
        $.call,
        $.filter,
        $.test,
        $.unary_expression,
        $.binary_expression,
        $.conditional_expression,
        $.arrow_function,
        $.spread,
        ...(components ? [$.component] : []),
      ),

    parenthesized_expression: $ => seq("(", choice($._expression, $.assignment), ")"),

    assignment: $ => seq(field("variable", $._expression), "=", field("value", $._expression)),

    // `a is in [b]` has it as its argument
    list: $ => prec(PREC.test, seq("[", choice(list($._expression), $.comprehension), "]")),

    // [a.b for a in c if a.d]
    comprehension: $ =>
      prec(
        PREC.ternary + 1,
        seq(
          field("body", $._expression),
          "for",
          field("item", $._targets),
          "in",
          field("iterator", $._expression),
          optional(seq("if", field("condition", $._expression))),
        ),
      ),

    tuple: $ => seq("(", optional(seq($._expression, ",", list($._expression))), ")"),

    dict: $ => seq("{", list(choice($.pair, $.identifier, $.spread)), "}"),

    // {a: 1}, {"a": 1}, {a.b: 1}, and in {% types {a?: "int"} %} the ones that can be missing
    pair: $ =>
      choice(
        prec(1, seq(field("key", alias($.identifier, $.property)), choice(":", "?:"), field("value", $._expression))),
        seq(field("key", $._expression), ":", field("value", $._expression)),
      ),

    spread: $ => prec(PREC.unary, seq(choice("...", "*", "**"), $._expression)),

    // a.b, a.0, a?.b, a.(b), and of the macros of Tera, a::b
    member: $ =>
      prec(
        PREC.postfix,
        choice(
          seq(
            field("object", $._expression),
            choice(".", "?."),
            field(
              "property",
              choice(alias($.identifier, $.property), alias($._index, $.property), $.parenthesized_expression),
            ),
          ),
          seq(field("object", $._expression), "::", field("property", alias($.identifier, $.property))),
        ),
      ),

    _index: _ => /\d+/,

    subscript: $ =>
      prec(PREC.postfix, seq(field("object", $._expression), choice("[", "?["), choice(field("index", $._expression), $.slice), "]")),

    slice: $ =>
      choice(
        seq(optional($._expression), ":", optional($._expression), optional(seq(":", optional($._expression)))),
        // The `::` of a[1::2] is the one of a::b
        seq($._expression, "::", optional($._expression)),
      ),

    call: $ => prec(PREC.postfix, seq(field("function", $._expression), $.arguments)),

    arguments: $ =>
      prec(
        PREC.postfix,
        prec.dynamic(1, seq("(", list(choice($._expression, $.argument, alias($._argument_with_colon, $.argument))), ")")),
      ),

    argument: $ => seq(field("name", $._argument_name), "=", field("value", $._expression)),

    _argument_with_colon: $ => seq(field("name", $._argument_name), ":", field("value", $._expression)),

    _argument_name: $ => prec(1, alias($.identifier, $.argument_name)),

    // a|b, a|b(c), and in Django, a|b:c
    filter: $ => prec.left(PREC.filter, seq(field("value", $._expression), "|", $._filter)),

    _filter: $ =>
      prec.right(
        PREC.filter,
        seq(
          field("name", $.filter_name),
          optional(choice($.arguments, ...(filter_argument ? [seq(":", field("argument", filter_argument($)))] : []))),
        ),
      ),

    filter_name: _ => DOTTED,

    // a is b, a is not b(c), a is divisible by(3), a is divisibleby 3
    test: $ =>
      prec.right(
        PREC.test,
        seq(
          field("value", $._expression),
          "is",
          optional("not"),
          field("name", $.test_name),
          optional(choice($.arguments, field("argument", $._expression))),
        ),
      ),

    test_name: _ => choice(DOTTED, seq("same", "as"), seq("divisible", "by")),

    unary_expression: $ =>
      choice(
        prec(PREC.not, seq(field("operator", "not"), field("operand", $._expression))),
        prec(PREC.unary, seq(field("operator", choice("-", "+")), field("operand", $._expression))),
      ),

    binary_expression: $ =>
      choice(
        ...[
          [PREC.or, choice("or", "xor", "??", "?:")],
          [PREC.and, "and"],
          [PREC.bitwise, choice("b-and", "b-or", "b-xor")],
          [
            PREC.comparison,
            choice("==", "!=", "===", "!==", "<", ">", "<=", ">=", "<=>", "in", $._not_in, "matches", $._two_words),
          ],
          [PREC.range, ".."],
          [PREC.additive, choice("+", "-")],
          [PREC.concat, "~"],
          [PREC.multiplicative, choice("*", "/", "//", "%")],
          [PREC.power, "**"],
        ].map(([precedence, operator]) =>
          prec.left(
            precedence,
            seq(field("left", $._expression), field("operator", operator), field("right", $._expression)),
          ),
        ),
      ),

    _not_in: _ => seq("not", "in"),

    _two_words: _ => choice(seq("starts", "with"), seq("ends", "with"), seq("has", choice("some", "every"))),

    // a if b else c, and a ? b : c
    conditional_expression: $ =>
      choice(
        prec.right(
          PREC.ternary,
          seq(
            field("consequence", $._expression),
            "if",
            field("condition", $._expression),
            optional(seq("else", field("alternative", $._expression))),
          ),
        ),
        prec.right(
          PREC.ternary,
          seq(
            field("condition", $._expression),
            "?",
            field("consequence", $._expression),
            optional(seq(":", field("alternative", $._expression))),
          ),
        ),
      ),

    // v => v.a, and (a, b) => a
    arrow_function: $ => prec.right(PREC.arrow, seq(field("parameters", $._expression), "=>", field("body", $._expression))),

    // Twig takes any sign that isn't of ASCII: {{ a|replace({«: ""}) }}
    identifier: _ => /[\p{L}\p{Pi}\p{Pf}_][\p{L}\p{N}\p{Pi}\p{Pf}_]*/,

    _number: $ => choice($.integer, $.float),

    integer: _ => /\d[\d_]*/,

    float: _ => /\d[\d_]*(\.\d[\d_]*([eE][+-]?\d+)?|[eE][+-]?\d+)/,

    boolean: _ => choice("true", "True", "false", "False"),

    none: _ => choice("none", "None", "null"),

    regex: _ => /r\/([^\/\\\r\n]|\\.)+\/[gimy]*/,

    string: $ =>
      choice(
        seq("'", repeat(choice(alias(token.immediate(prec(1, /[^'\\]+/)), $.string_content), $.escape_sequence)), token.immediate("'")),
        seq("`", optional(alias(token.immediate(prec(1, /[^`]+/)), $.string_content)), token.immediate("`")),
        seq(
          '"',
          repeat(
            choice(
              alias(token.immediate(prec(1, /[^"\\#]+/)), $.string_content),
              alias(token.immediate(prec(1, "#")), $.string_content),
              $.escape_sequence,
              $.interpolation,
            ),
          ),
          token.immediate('"'),
        ),
      ),

    escape_sequence: _ => token.immediate(prec(1, /\\(.|\r?\n)/)),

    // The one of Twig
    interpolation: $ => seq(token.immediate(prec(2, "#{")), $._expression, "}"),

    // {{ a # and up to the end of the line }}, of Twig
    line_comment: _ => /#[^\r\n]*/,
  };
};

const jinja_externals = $ => [$.text, $._tag_start, $._clause_start, $.raw_text, $.front_matter, $._recovery];

// `a is b (c, d)` has arguments
const jinja_conflicts = $ => [[$.arguments, $.tuple]];
