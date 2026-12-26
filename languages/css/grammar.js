const sep1 = (separator, rule) => seq(rule, repeat(seq(separator, rule)));

const sep = (separator, rule) => optional(sep1(separator, rule));

// What an at-rule says before its block: @container name (width > 10px) and style(--a: b)
const prelude = $ => sep1(",", repeat1($._prelude));

// The ones whose argument is a selector: those of the standard and those of the frameworks
const OF_SELECTORS = ["global", "has", "host", "host-context", "is", "local", "not", "where"];

module.exports = grammar(upstream, {
  name: "css",

  conflicts: ($, original) => original.concat([[$.postcss_statement, $._prelude], [$._selector, $._tight_declaration]]),

  rules: {
    // The last one of a `style="a: b"` needs no `;`
    stylesheet: $ =>
      seq(
        repeat(choice($._top_level_item, ";", $._mixin, alias(choice("<!--", "-->"), $.comment))),
        // Or the selectors alone of a `querySelector("a > b")`. In `a:b` the scanner can't tell which it is.
        optional(choice(alias($.last_declaration, $.declaration), alias($._tight_declaration, $.declaration), $.selectors)),
      ),

    block: $ =>
      seq(
        "{",
        repeat(choice($._block_item, ";", $._mixin)),
        optional(choice(alias($.last_declaration, $.declaration), alias($.identifier, $.plain_value))),
        "}",
      ),

    // The `${mixin};` of a template
    _mixin: $ => seq(alias($.identifier, $.plain_value), ";"),

    // At-rules

    import_statement: $ => seq("@import", $._value, optional(prelude($)), ";"),

    at_rule: $ =>
      choice(
        seq($.at_keyword, optional(prelude($)), choice(";", $.block)),
        // @apply --mixin(1px) { color: red }
        seq(alias("@apply", $.at_keyword), choice($._mixin_name, $._mixin_call), optional($.block)),
        seq(alias("@custom-variant", $.at_keyword), $._value, choice(seq(alias($._variants, $.selector_query), ";"), ";", $.block)),
      ),

    _mixin_name: $ => alias($._custom_name, $.plain_value),
    _mixin_call: $ => alias($.mixin_call, $.call_expression),
    mixin_call: $ => seq(alias($._custom_name, $.function_name), $.arguments),
    _custom_name: _ => token(prec(1, /--[a-zA-Z_][a-zA-Z0-9_-]*/)),

    // @apply hover:bg-[#fff] !w-1/2;
    postcss_statement: ($, original) =>
      choice(
        original,
        seq(
          alias("@apply", $.at_keyword),
          repeat(choice($.important, alias(token(prec(-1, /[^\s;{}]+/)), $.plain_value))),
          ";",
        ),
      ),

    _prelude: $ =>
      choice(
        $._query,
        $.plain_value,
        $.string_value,
        $.color_value,
        $.integer_value,
        $.float_value,
        $.important,
        $.important_value,
        $.page_selector,
        // @source not "a"
        seq("not", $.string_value),
        alias(choice($._any, $._syntax), $.plain_value),
      ),

    // @page :first
    page_selector: $ => seq(":", alias($.identifier, $.class_name)),

    // @custom-variant dark (&:where(.dark, .dark *), @media print)
    _variants: $ => seq("(", sep1(",", choice($._selector, $._variant)), ")"),

    _variant: $ =>
      choice(
        seq(alias(choice("@container", "@media", "@supports"), $.at_keyword), repeat1($._query)),
        seq(alias("@scope", $.at_keyword), $._scope),
      ),

    // <length>, <color>#
    _syntax: _ => /<[a-zA-Z-]+>[+#]?/,

    // @utility tab-*
    _any: _ => /[a-zA-Z0-9-]*-?\*/,

    keyframe_block: $ =>
      seq(
        sep1(",", choice($.from, $.to, seq(optional($.plain_value), choice($.integer_value, $.float_value)))),
        $.block,
      ),

    scope_statement: $ => seq("@scope", optional($._scope), $.block),

    _scope: $ => {
      const selectors = seq("(", sep1(",", $._selector), ")");

      return choice(seq(selectors, optional(seq("to", selectors))), seq("to", selectors));
    },

    // Queries

    _query: ($, original) =>
      choice(original, alias($.range_query, $.feature_query), $.call_expression, alias(/\\0[a-z]+/, $.keyword_query)),

    // (400px <= width <= 700px)
    range_query: $ => seq("(", $._range_value, repeat1(seq(choice("<", "<=", ">", ">=", "="), $._range_value)), ")"),

    _range_value: $ =>
      choice(
        alias($.identifier, $.feature_name),
        $.call_expression,
        seq(choice($.integer_value, $.float_value), optional(seq("/", choice($.integer_value, $.float_value)))),
      ),

    // Selectors

    pseudo_class_selector: $ =>
      seq(
        optional($._selector),
        alias($._pseudo_class_selector_colon, ":"),
        choice(
          seq(
            alias(choice(...OF_SELECTORS), $.class_name),
            alias($.pseudo_class_with_selector_arguments, $.arguments),
          ),
          $._nth_child_pseudo_class_selector,
          seq($.class_name, optional(alias($.pseudo_class_arguments, $.arguments))),
          // `:host` and `:global` go with none too
          alias(choice("global", "host", "local"), $.class_name),
        ),
      ),

    attribute_selector: $ =>
      seq(
        optional($._selector),
        token(prec(1, "[")),
        alias(choice($.identifier, $.namespace_selector), $.attribute_name),
        optional(
          seq(
            choice("=", "~=", "^=", "|=", "*=", "$="),
            $._value,
            optional(alias(token(prec(1, /[iIsS]/)), $.attribute_flag)),
          ),
        ),
        "]",
      ),

    pseudo_class_nth_child_arguments: $ =>
      prec(
        -1,
        seq(
          token.immediate("("),
          choice(
            alias(choice("even", "odd", $._nth_functional_notation), $.plain_value),
            $.integer_value,
          ),
          optional(seq("of", sep1(",", $._selector))),
          ")",
        ),
      ),

    // `.a&` and `&&`, and `&-b` in what isn't of the standard
    nesting_selector: $ => seq(optional($._selector), "&", optional(token.immediate(/[a-zA-Z0-9_-]+/))),

    // Declarations. The value of a `--name` can be nothing, or a block.

    declaration: $ => prec(1, seq($._declaration, ";")),

    last_declaration: $ => prec(1, $._declaration),

    _tight_declaration: $ =>
      prec.dynamic(
        1,
        seq(
          alias($.identifier, $.property_name),
          alias($._pseudo_class_selector_colon, ":"),
          sep1(optional(","), $._value),
          optional($.important),
        ),
      ),

    _declaration: $ =>
      seq(
        alias(choice($.identifier, $._hack, $._names), $.property_name),
        ":",
        optional(choice(sep1(optional(","), $._value), $.block)),
        optional($.important),
      ),

    // *zoom: 1
    _hack: _ => /\*[a-zA-Z-]+/,

    // --color-*: initial
    _names: _ => /--[a-zA-Z0-9-_]*\*/,

    important: _ => /!\s*[iI][mM][pP][oO][rR][tT][aA][nN][tT]/,

    // Values

    _value: ($, original) =>
      choice(
        original,
        prec(-1, $.escape_sequence),
        // `[type=url]`, and not `url(a)`
        prec(-1, alias("url", $.plain_value)),
        prec(-1, alias(/\\0\//, $.escape_sequence)),
        prec(-1, alias($._syntax, $.plain_value)),
        prec(-1, alias($._path, $.plain_value)),
      ),

    // theme(fontSize.xs[1].lineHeight)
    _path: _ => /[a-zA-Z][a-zA-Z0-9_-]*(\.[a-zA-Z0-9_-]+)+(\[[^\]\s]*\][a-zA-Z0-9_.-]*)+/,

    parenthesized_value: $ => seq("(", repeat1(choice($._value, ":", ",")), ")"),

    grid_value: $ => seq("[", repeat(choice($._value, ",")), "]"),

    call_expression: $ =>
      choice(
        seq(alias(choice($.identifier, token(prec(1, /progid:[a-zA-Z.]+/))), $.function_name), $.arguments),
        seq(alias("url", $.function_name), alias($.url_arguments, $.arguments)),
      ),

    // An address with no quotes is one token: https://www.w3.org/TR/css-syntax-3/#consume-url-token
    url_arguments: $ =>
      seq(
        token.immediate("("),
        optional(
          choice(
            alias(token(prec(1, /[^\s"'()\\]([^\s()\\]|\\.)*/)), $.plain_value),
            repeat1(choice($.string_value, $.call_expression)),
          ),
        ),
        ")",
      ),

    arguments: $ =>
      seq(token.immediate("("), sep(choice(",", ";"), repeat(choice($._value, $.braced_value, ":"))), ")"),

    // --a({ b, c }, d)
    braced_value: $ => seq("{", sep(",", repeat1($._value)), "}"),

    float_value: $ =>
      seq(token(/[-+]?(\d*\.\d+([eE][-+]?\d+)?|\d+[eE][-+]?\d+)/), optional($.unit)),

    escape_sequence: _ => token(seq("\\", choice(/[0-9a-fA-F]{1,6}\s?/, /[^0-9a-fA-F\r\n]/, /\r?\n/))),

    // #\31 0, #a\:b
    id_selector: ($, original) =>
      choice(original, seq(optional($._selector), "#", alias($._name_with_escapes, $.id_name))),
    _name_with_escapes: _ =>
      /[a-zA-Z0-9-_\u{A0}-\u{10FFFF}]*(\\([0-9a-fA-F]{1,6}\s?|[^0-9a-fA-F\r\n])[a-zA-Z0-9-_\u{A0}-\u{10FFFF}]*)+/u,

    // A `:` with a blank after it divides, and `hover:underline` is one word
    plain_value: _ =>
      token(
        seq(
          repeat(choice(/[-_]/, /\/[^\*\s,;!{}()\[\]]/)),
          /[a-zA-Z]/,
          repeat(choice(/[^/\s,;:!{}()\[\]]/, /:+[^:\s,;!{}()\[\]]/, /\/[^\*\s,;!{}()\[\]]/)),
        ),
      ),

    identifier: _ =>
      /--([a-zA-Z0-9-_\u{A0}-\u{10FFFF}]|\\[^\r\n])*|-?[a-zA-Z_\u{A0}-\u{10FFFF}][a-zA-Z0-9-_\u{A0}-\u{10FFFF}]*/u,
  },
});
