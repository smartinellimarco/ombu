// https://velocity.apache.org/engine/devel/vtl-reference.html
// https://github.com/apache/velocity-engine/blob/master/velocity-engine-core/src/main/parser/Parser.jjt
const PREC = { or: 1, and: 2, equality: 3, relation: 4, sum: 5, product: 6, unary: 7 };

// #if, and #{if} when what is after it is a letter
const directive = name => alias(token(choice(`#${name}`, `#{${name}}`)), `#${name}`);

const list_of = rule => seq(rule, repeat(seq(",", rule)));

module.exports = grammar({
  name: "velocity",

  // What isn't of the language is text: a `$` or a `#` that starts nothing is of it
  externals: $ => [
    $.text,
    $.escape,
    $.raw_text,
    $._string_start,
    $.string_text,
    $._string_end,
    $._dot,
    $._call_start,
    $._index_start,
  ],

  extras: $ => [/\s/, $.comment, $.block_comment],

  rules: {
    document: $ => repeat($._statement),

    comment: _ => token(/##[^\r\n]*/),
    block_comment: _ => token(/#\*([^*]|\*+[^*#])*\*+#/),

    _statement: $ =>
      choice(
        $.text,
        $.escape,
        $.unparsed,
        $.reference,
        $.set_directive,
        $.if_directive,
        $.foreach_directive,
        $.macro_directive,
        $.define_directive,
        $.directive,
        $.macro_call,
        $.block_macro_call,
      ),

    // #[[ a $b ]]#
    unparsed: $ => seq("#[[", optional($.raw_text), "]]#"),

    block: $ => repeat1($._statement),

    // #set( $a.b = 1 )
    set_directive: $ =>
      seq(
        directive("set"),
        "(",
        field("left", $.reference),
        "=",
        field("right", $._expression),
        ")",
      ),

    // #if($a) b #elseif($c) d #else e #end
    if_directive: $ =>
      seq(
        directive("if"),
        $._condition,
        optional(field("consequence", $.block)),
        repeat(field("alternative", $.elseif_clause)),
        optional(field("alternative", $.else_clause)),
        directive("end"),
      ),
    elseif_clause: $ =>
      seq(directive("elseif"), $._condition, optional(field("consequence", $.block))),
    else_clause: $ => seq(directive("else"), optional(field("body", $.block))),
    _condition: $ => seq("(", field("condition", $._expression), ")"),

    // #foreach($a in $b) c #else d #end
    foreach_directive: $ =>
      seq(
        directive("foreach"),
        "(",
        field("left", $.reference),
        "in",
        field("right", $._expression),
        ")",
        optional(field("body", $.block)),
        optional(field("alternative", $.else_clause)),
        directive("end"),
      ),

    // #macro(a $b $c = 1) d #end
    macro_directive: $ =>
      seq(
        directive("macro"),
        "(",
        field("name", $.macro_name),
        repeat(seq(optional(","), field("parameter", $.parameter))),
        ")",
        optional(field("body", $.block)),
        directive("end"),
      ),
    macro_name: _ => /[A-Za-z_]\w*/,
    parameter: $ =>
      seq(field("name", $.reference), optional(seq("=", field("default", $._value)))),

    // #define($a) b #end
    define_directive: $ =>
      seq(
        directive("define"),
        "(",
        field("name", $.reference),
        ")",
        optional(field("body", $.block)),
        directive("end"),
      ),

    // #parse("a.vm")
    directive: $ =>
      choice(
        seq(
          choice(...["evaluate", "include", "parse"].map(directive)),
          field("arguments", $.arguments),
        ),
        directive("break"),
        directive("stop"),
      ),

    // #a($b 1)
    macro_call: $ =>
      seq(field("name", alias($._call_name, $.macro_name)), field("arguments", $.arguments)),
    _call_name: _ => /#([A-Za-z_]\w*|\{[A-Za-z_]\w*\})/,

    // #@a($b) c #end, and the directives that have a body: #literal() is of the first versions, and #try
    // of XWiki
    block_macro_call: $ =>
      seq(
        field(
          "name",
          alias(
            choice("#literal", "#try", /#(@[A-Za-z_]\w*|\{@[A-Za-z_]\w*\})/),
            $.macro_name,
          ),
        ),
        field("arguments", $.arguments),
        optional(field("body", $.block)),
        directive("end"),
      ),

    arguments: $ =>
      seq("(", optional(seq($._argument, repeat(seq(optional(","), $._argument)))), ")"),
    _argument: $ => choice($._value, $.word),
    word: _ => token(prec(-1, /[A-Za-z_]\w*/)),

    // $a.b($c)[0] and $!{a|"b"}
    reference: $ =>
      prec.right(
        seq(
          choice("$", "$!"),
          choice(
            $._path,
            seq(
              token.immediate("{"),
              $._path,
              optional(seq("|", field("default", $._expression))),
              "}",
            ),
          ),
        ),
      ),
    _path: $ => choice($.identifier, $.member, $.call, $.index),
    identifier: _ => token.immediate(/[A-Za-z_]\w*/),
    member: $ =>
      seq(field("object", $._path), alias($._dot, "."), field("property", $.property)),
    property: _ => token.immediate(/[A-Za-z_]\w*/),
    call: $ =>
      seq(field("function", $.member), field("arguments", alias($._call_arguments, $.arguments))),
    _call_arguments: $ => seq(alias($._call_start, "("), optional(list_of($._expression)), ")"),
    index: $ => seq(field("object", $._path), alias($._index_start, "["), $._expression, "]"),

    _value: $ =>
      choice($.reference, $.string, $.number, $.boolean, $.null, $.range, $.list, $.map),
    _expression: $ =>
      choice($._value, $.unary_expression, $.binary_expression, $.parenthesized_expression),
    parenthesized_expression: $ => seq("(", $._expression, ")"),
    unary_expression: $ =>
      prec(PREC.unary, seq(field("operator", choice("!", "not", "-")), $._expression)),
    binary_expression: $ =>
      choice(
        ...[
          [PREC.or, "||", "or"],
          [PREC.and, "&&", "and"],
          [PREC.equality, "==", "!=", "eq", "ne"],
          [PREC.relation, "<", "<=", ">", ">=", "lt", "le", "gt", "ge"],
          [PREC.sum, "+", "-"],
          [PREC.product, "*", "/", "%"],
        ].map(([level, ...operators]) =>
          prec.left(
            level,
            seq(
              field("left", $._expression),
              field("operator", choice(...operators)),
              field("right", $._expression),
            ),
          ),
        ),
      ),

    // "a $b" and 'c'. A quote inside is said twice, the ones of a string in it too: "a $b.c(""d"")".
    string: $ =>
      choice(
        seq(
          alias($._string_start, '"'),
          repeat(choice($.string_text, $.reference)),
          alias($._string_end, '"'),
        ),
        seq("'", optional(alias($._single_text, $.string_text)), "'"),
      ),
    _single_text: _ => repeat1(choice(token.immediate(prec(1, /[^']+/)), token.immediate("''"))),
    number: _ => /-?\d+(\.\d+)?([eE][+-]?\d+)?|-?\.\d+([eE][+-]?\d+)?/,
    boolean: _ => choice("true", "false"),
    null: _ => "null",

    // [1..$a]
    range: $ => seq("[", field("from", $._bound), "..", field("to", $._bound), "]"),
    _bound: $ => choice($.reference, $.number),
    list: $ => seq("[", optional(list_of($._expression)), optional(","), "]"),
    map: $ => seq("{", optional(list_of($.pair)), optional(","), "}"),
    pair: $ =>
      seq(field("key", choice($._value, $.word)), ":", field("value", $._expression)),
  },
});
