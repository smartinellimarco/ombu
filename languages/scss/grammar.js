const sep1 = (separator, rule) => seq(rule, repeat(seq(separator, rule)));

const sep = (separator, rule) => optional(sep1(separator, rule));

const escape = /\\([0-9a-fA-F]{1,6}[ \t]?|[^0-9a-fA-F\r\n])/;

const letter = choice(/[a-zA-Z_\u{A0}-\u{10FFFF}]/u, escape);

const letters = repeat(choice(/[a-zA-Z0-9-_\u{A0}-\u{10FFFF}]/u, escape));

module.exports = grammar(upstream, {
  name: "scss",

  rules: {
    stylesheet: $ => repeat(choice($._top_level_item, ";", alias(choice("<!--", "-->"), $.comment))),

    // Names, in one word: a-#{$b}-0

    _identifier: _ => token(choice(seq("--", letters), seq(optional("-"), letter, letters))),

    _identifier_with_interpolation: $ =>
      prec.right(1, seq(choice($._identifier, $.interpolation, token(/-+/)), repeat($._name_part))),

    _name_part: $ =>
      choice(token.immediate(repeat1(choice(/[a-zA-Z0-9-_\u{A0}-\u{10FFFF}]/u, escape))), alias($._immediate_interpolation, $.interpolation)),

    _immediate_interpolation: $ =>
      seq(alias(token.immediate("#{"), "#{"), sep1(",", repeat1(choice($._value, $._expression))), "}"),

    // At-rules

    // @content($breakpoint)
    content_at_rule: $ => seq(alias("@content", $.at_keyword), optional($.arguments), ";"),

    // @include loop() using ($breakpoint) { ... }
    include_statement: $ =>
      seq(
        "@include",
        optional(
          seq(field("module", alias($._identifier, $.module)), token.immediate("."), $._no_whitespace),
        ),
        alias($._identifier, $.mixin_name),
        optional(alias($.include_arguments, $.arguments)),
        choice(seq(optional(seq("using", $.parameters)), $.mixin_block), ";"),
      ),

    include_argument: $ =>
      seq(
        optional(seq(alias($._variable_identifier, $.argument_name), ":")),
        repeat1(choice(alias($._value, $.argument_value), $.important)),
      ),

    visibility_parameters: $ =>
      sep1(",", choice(alias($._identifier, $.identifier), alias($._variable_identifier, $.variable_value))),

    keyframes_statement: $ =>
      seq(
        choice("@keyframes", alias(/@-[a-z]+-keyframes/, $.at_keyword)),
        field("name", choice(alias($._identifier_with_interpolation, $.keyframes_name), $.string_value)),
        $.keyframe_block_list,
      ),

    keyframe_block: $ =>
      seq(sep1(",", choice($.from, $.to, $.integer_value, $.float_value, seq($.interpolation, optional($.unit)))), $.block),

    // `@each $a, $b, $c in d e, f g { }`
    each_statement: $ =>
      seq(
        "@each",
        choice(
          alias($._variable_identifier, $.value),
          seq(alias($._variable_identifier, $.key), repeat1(seq(",", alias($._variable_identifier, $.value)))),
        ),
        "in",
        $._list,
        $.block,
      ),

    container_statement: $ =>
      seq(
        "@container",
        optional(alias($._identifier_with_interpolation, $.container_name)),
        sep1(",", $._query),
        $.block,
      ),

    // The one of css has types: @function --negate(--value <length>) returns <length>
    function_statement: $ =>
      seq(
        "@function",
        alias($._identifier, $.name),
        optional($.parameters),
        optional(seq("returns", $.syntax_type)),
        $.block,
      ),

    parameter: ($, original) =>
      choice(
        original,
        seq(
          alias($._identifier, $.variable_name),
          optional($.syntax_type),
          optional(seq(":", alias($._value, $.default_value))),
        ),
      ),

    // Declarations. The value of a `--name` can be nothing.

    declaration: $ => seq($._declaration, ";"),

    last_declaration: $ => prec(1, $._declaration),

    _declaration: $ =>
      choice(
        seq(
          alias($._variable_identifier, $.variable_name),
          ":",
          $._list,
          repeat(choice($.default, $.global)),
        ),
        seq(
          alias(choice($._identifier_with_interpolation, $._hack, $._names), $.property_name),
          ":",
          optional($._list),
          optional($.important),
        ),
      ),

    // --color-*: initial
    _names: _ => /--[a-zA-Z0-9-_]*\*/,

    // font: 12px { family: a }
    nested_declaration: $ =>
      seq(alias($._identifier_with_interpolation, $.property_name), ":", optional($._list), $.block),

    _list: $ => sep1(optional(","), $._value),

    // *zoom: 1
    _hack: _ => /\*[a-zA-Z-]+/,

    // Queries

    _query: ($, original) =>
      choice(original, alias($._variable_identifier, $.variable_value), $.variable_module, alias(/\\0[a-z]+/, $.keyword_query)),

    feature_query: $ => prec(-1, seq("(", $._feature, ":", repeat1($._value), ")")),

    _feature: $ => choice(alias($._identifier_with_interpolation, $.feature_name), alias($._variable_identifier, $.variable_value)),

    _range_value: ($, original) =>
      choice(original, $.interpolation, $.variable_module, $.call_expression, $.parenthesized_value),

    // Selectors

    // `&-b` goes on with the class around
    class_selector: $ =>
      prec(
        1,
        choice(
          seq(optional($._selector), ".", $._no_whitespace, alias($._identifier_with_interpolation, $.class_name)),
          seq(optional($._selector), $.nesting_selector, alias($._suffix, $.class_name)),
        ),
      ),

    _suffix: $ => prec.right(repeat1($._name_part)),

    child_selector: $ =>
      prec.left(seq(field("left", $._selector), choice(">", ">>>", "/deep/"), field("right", $._selector))),

    attribute_selector: $ =>
      seq(
        optional($._selector),
        token(prec(1, "[")),
        alias(choice($._identifier_with_interpolation, $.namespace_selector), $.attribute_name),
        optional(
          seq(
            choice("=", "~=", "^=", "|=", "*=", "$="),
            $._value,
            optional(alias(/[iIsS]/, $.attribute_flag)),
          ),
        ),
        "]",
      ),

    pseudo_class_arguments: $ =>
      seq(
        token.immediate("("),
        sep(
          ",",
          choice(
            prec.dynamic(3, $.relative_selector),
            prec.dynamic(1, $._selector),
            $._nth,
            alias($._variable_identifier, $.variable_value),
          ),
        ),
        ")",
      ),

    // 2n + 1 of .a
    _nth: $ =>
      prec.right(
        seq(
          choice(
            $.integer_value,
            alias(/[+-]?\d*n(\s*[+-]\s*\d+)?/, $.plain_value),
            seq($.interpolation, alias(token.immediate(/n?\s*[+-]\s*(\d+)?/), $.plain_value), optional($.interpolation)),
          ),
          optional(seq("of", sep1(",", $._selector))),
        ),
      ),

    // Values

    important: _ => /!\s*[iI][mM][pP][oO][rR][tT][aA][nN][tT]/,

    _value: ($, original) =>
      choice(
        original,
        // `[type=url]`, and not `url(a)`
        prec(-1, alias("url", $.plain_value)),
        alias(/[uU]\+[0-9a-fA-F?]+(-[0-9a-fA-F]+)?/, $.plain_value),
        alias(token(prec(1, "\\0/")), $.plain_value),
      ),

    // alpha(opacity=50)
    _binary_operator: ($, original) => choice(original, "="),

    call_expression: ($, original) =>
      choice(
        original,
        seq(
          field("name", alias(token(prec(1, /progid:[a-zA-Z.]+/)), $.function_name)),
          field("arguments", $.arguments),
        ),
      ),

    // url(data:image/png;base64,iVBOR=)
    _value_allowed_in_url_function: ($, original) =>
      choice(original, alias(token(prec(2, /data:([^\s"'()\\]|\\.)+/)), $.plain_value)),
  },
});
