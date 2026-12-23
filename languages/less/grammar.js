// Less, written from its docs: https://lesscss.org/features and https://lesscss.org/functions
// The names of the nodes are the ones of the grammar of css.

const sep1 = (separator, rule) => seq(rule, repeat(seq(separator, rule)));

const sep = (separator, rule) => optional(sep1(separator, rule));

const args = $ => seq(sep(choice(",", ";"), $.argument), optional(";"));

const name = /--([a-zA-Z0-9-_\u{A0}-\u{10FFFF}])*|-?[a-zA-Z_\u{A0}-\u{10FFFF}][a-zA-Z0-9-_\u{A0}-\u{10FFFF}]*/u;

module.exports = grammar({
  name: "less",

  extras: $ => [/\s/, $.comment, $.js_comment],

  externals: $ => [
    $._descendant_operator,
    $._pseudo_class_selector_colon,
    // With a blank after it or none before: `@a - @b` takes away, and `0 -@b` is two values
    $._plus,
    $._minus,
    // The end of a statement with no `;`, before a `}` or the end of the file
    $._end,
    $._error_recovery,
  ],

  // `#a > .b` is a selector before a `{`, and the name of a mixin before a `(` or a `;`
  conflicts: $ => [
    [$.class_selector, $._mixin_step],
    [$.id_selector, $._mixin_step],
  ],

  rules: {
    stylesheet: $ => repeat(choice($._statement, ";", alias(choice("<!--", "-->"), $.comment))),

    block: $ => seq("{", repeat(choice($._statement, ";")), "}"),

    _statement: $ =>
      choice(
        $.declaration,
        $.rule_set,
        $.mixin_definition,
        $.mixin_statement,
        $.extend_statement,
        $.call_statement,
        $.import_statement,
        $.plugin_statement,
        $.media_statement,
        $.charset_statement,
        $.namespace_statement,
        $.keyframes_statement,
        $.supports_statement,
        $.scope_statement,
        $.at_rule,
      ),

    _semicolon: $ => choice(";", $._end),

    // Declarations

    declaration: $ =>
      seq(
        choice(alias($._name, $.property_name), alias(choice($._hack, $._number_name), $.property_name), $._variable_name),
        choice(":", $.merge_operator),
        choice(seq(optional($._list), $._semicolon), prec.right(seq($.block, optional(";")))),
      ),

    // A variable can have the name of a rule: @container: 960px;
    _variable_name: $ =>
      choice(
        $.variable,
        alias(choice("@import", "@plugin", "@media", "@namespace", "@supports", "@scope"), $.variable),
      ),

    // *zoom: 1
    _hack: _ => /\*[a-zA-Z-]+/,

    // The key of a map: 100: #fff
    _number_name: _ => /\d+/,

    // background+: url(a.png)
    merge_operator: _ => token(seq(/\+_?/, /\s*/, ":")),

    _list: $ => seq(sep1(optional(","), $._value), optional(",")),

    // Mixins

    mixin_definition: $ =>
      seq($.mixin_name, alias($._mixin_arguments, $.parameters), optional($.when_condition), $.block),

    // .a(1, 2) !important; and a ruleset in a variable: @rules();
    mixin_statement: $ =>
      seq(
        choice(
          seq($.mixin_name, optional(alias($._mixin_arguments, $.arguments))),
          seq($.variable, alias($._call_arguments, $.arguments)),
        ),
        optional($.important),
        $._semicolon,
      ),

    mixin_name: $ =>
      prec.right(seq($._mixin_step, repeat(seq(optional(choice(">", $._descendant_operator)), $._mixin_step)))),

    _mixin_step: $ =>
      prec(1, choice(seq(".", $.class_name), seq("#", $.id_name))),

    _mixin_arguments: $ => seq("(", args($), ")"),

    // .a when (@b > 1) and (iscolor(@c)), not (@d)
    when_condition: $ =>
      prec.right(
        seq(
          "when",
          sep1(
            choice("and", "or", ","),
            seq(optional("not"), choice($.parenthesized_value, $.call_expression, $.variable)),
          ),
        ),
      ),

    // &:extend(.a all);
    extend_statement: $ => seq($.pseudo_class_selector, $._semicolon),

    // each(@list, { ... });
    call_statement: $ => seq($.call_expression, $._semicolon),

    // At-rules

    import_statement: $ =>
      seq("@import", optional($.import_options), choice($._string, $.call_expression, $.variable), optional($._prelude), $._semicolon),

    plugin_statement: $ => seq("@plugin", optional($.import_options), $._string, $._semicolon),

    // @import (reference, optional) "a";
    import_options: $ => seq("(", sep1(",", alias($.identifier, $.plain_value)), ")"),

    media_statement: $ => seq("@media", $._prelude, $.block),

    charset_statement: $ => seq("@charset", $._string, $._semicolon),

    namespace_statement: $ =>
      seq(
        "@namespace",
        optional(choice(alias($._name, $.namespace_name), $.variable)),
        choice($._string, $.call_expression),
        $._semicolon,
      ),

    supports_statement: $ => seq("@supports", $._prelude, $.block),

    scope_statement: $ =>
      seq(
        "@scope",
        optional(seq("(", sep1(",", $._selector), ")")),
        optional(seq("to", "(", sep1(",", $._selector), ")")),
        $.block,
      ),

    keyframes_statement: $ =>
      seq(
        choice("@keyframes", alias(/@-[a-z]+-keyframes/, $.at_keyword)),
        choice(alias($._name, $.keyframes_name), $._string, $.variable, $.lookup_expression),
        $.keyframe_block_list,
      ),

    keyframe_block_list: $ => seq("{", repeat(choice($.keyframe_block, $.mixin_statement, ";")), "}"),

    keyframe_block: $ =>
      seq(sep1(",", choice($.from, $.to, $.integer_value, $.float_value, $.interpolation, $.escaped_value)), $.block),

    from: _ => "from",

    to: _ => "to",

    at_rule: $ =>
      seq(
        choice(
          alias($.variable, $.at_keyword),
          seq(alias("@page", $.at_keyword), optional(alias($.identifier, $.keyword_query)), optional($.page_selector)),
        ),
        optional($._prelude),
        choice($.block, $._semicolon),
      ),

    // @page :first
    page_selector: $ => seq(":", alias($.identifier, $.class_name)),

    // Queries

    _prelude: $ => sep1(",", repeat1($._query)),

    _query: $ =>
      choice(
        alias(choice($._name, $._layer_name), $.keyword_query),
        $.feature_query,
        $.parenthesized_query,
        $.binary_query,
        $.unary_query,
        $.selector_query,
        $.call_expression,
        $.variable,
        $.lookup_expression,
        $._string,
        $.integer_value,
        $.float_value,
        $.important,
        alias(/\\0[a-z]*/, $.escape_sequence),
        alias($._syntax, $.plain_value),
      ),

    // @layer base.buttons
    _layer_name: $ => seq($.identifier, repeat1(seq(token.immediate("."), $.identifier))),

    // (min-width: 1px), (width >= 1px) and (1px < width <= 2px)
    feature_query: $ =>
      seq(
        "(",
        choice(
          seq($._feature, ":", repeat1($._value)),
          seq(
            $._range_value,
            repeat1(seq(choice("<", "<=", ">", ">=", "="), choice($._range_value, $.parenthesized_value))),
          ),
        ),
        ")",
      ),

    _feature: $ => choice(alias($._name, $.feature_name), $.variable),

    _range_value: $ => choice($._feature, $.integer_value, $.float_value, $.call_expression),

    parenthesized_query: $ => seq("(", $._query, ")"),

    binary_query: $ => prec.left(seq($._query, choice("and", "or"), $._query)),

    unary_query: $ => prec(1, seq(choice("not", "only"), $._query)),

    selector_query: $ => seq("selector", "(", $._selector, ")"),

    // Selectors

    rule_set: $ => seq(sep1(",", seq($.selectors, optional($.when_condition))), $.block),

    selectors: $ => prec.right(seq(sep1(",", $._selector), optional(","))),

    _selector: $ =>
      choice(
        $.universal_selector,
        alias($._name, $.tag_name),
        $.class_selector,
        $.id_selector,
        $.nesting_selector,
        $._nested_selector,
        $.pseudo_class_selector,
        $.pseudo_element_selector,
        $.attribute_selector,
        $.namespace_selector,
        $.child_selector,
        $.descendant_selector,
        $.sibling_selector,
        $.adjacent_sibling_selector,
        $._string,
      ),

    universal_selector: _ => "*",

    nesting_selector: _ => "&",

    // .a&, &&
    _nested_selector: $ => prec(1, seq($._selector, alias(token.immediate("&"), $.nesting_selector))),

    // .a, and `&-b`, which goes on with the class around
    class_selector: $ =>
      prec(
        1,
        choice(
          seq(optional($._selector), ".", $.class_name),
          seq(choice($.nesting_selector, $._nested_selector), alias($._suffix, $.class_name)),
        ),
      ),

    _suffix: $ => prec.right(repeat1($._name_part)),

    id_selector: $ => prec(1, seq(optional($._selector), "#", $.id_name)),

    class_name: $ => choice($._name, $._digits),

    id_name: $ => choice($._name, $._digits),

    // #808080, .3d
    _digits: $ => seq(alias(token.immediate(/\d+/), $.identifier), optional($._suffix)),

    pseudo_class_selector: $ =>
      prec(
        1,
        seq(
          optional($._selector),
          alias($._pseudo_class_selector_colon, ":"),
          alias($._name, $.class_name),
          optional(alias($._selector_arguments, $.arguments)),
        ),
      ),

    pseudo_element_selector: $ =>
      prec(
        1,
        seq(
          optional($._selector),
          "::",
          alias($._name, $.tag_name),
          optional(alias($._selector_arguments, $.arguments)),
        ),
      ),

    _selector_arguments: $ =>
      seq(token.immediate("("), sep(",", choice($._selector, $.variable, $._nth)), ")"),

    // 2n + 1 of .a
    _nth: $ =>
      prec.right(
        seq(
          choice(
            $.integer_value,
            alias(/[+-]?\d*n(\s*[+-]\s*\d+)?/, $.plain_value),
            seq($.interpolation, alias(token.immediate(/n?\s*[+-]\s*\d+/), $.plain_value)),
          ),
          optional(seq("of", sep1(",", $._selector))),
        ),
      ),

    attribute_selector: $ =>
      prec(
        1,
        seq(
          optional($._selector),
          token(prec(1, "[")),
          alias(choice($._name, $.namespace_selector), $.attribute_name),
          optional(
            seq(
              choice("=", "~=", "^=", "|=", "*=", "$="),
              choice($._string, alias($._name, $.plain_value), $.integer_value, $.variable),
              optional(alias(/[iIsS]/, $.attribute_flag)),
            ),
          ),
          "]",
        ),
      ),

    namespace_selector: $ => prec.left(2, seq(optional($._selector), "|", $._selector)),

    child_selector: $ => prec.left(seq(optional($._selector), choice(">", ">>>", "/deep/"), $._selector)),

    descendant_selector: $ => prec.left(seq($._selector, $._descendant_operator, $._selector)),

    sibling_selector: $ => prec.left(seq(optional($._selector), "~", $._selector)),

    adjacent_sibling_selector: $ => prec.left(seq(optional($._selector), "+", $._selector)),

    // Values

    _value: $ =>
      choice(
        alias($._name, $.plain_value),
        alias($._unicode_range, $.plain_value),
        $.color_value,
        $.integer_value,
        $.float_value,
        $._string,
        $.javascript_value,
        $.variable,
        $.property_value,
        $.lookup_expression,
        $.mixin_call,
        $.call_expression,
        $.unary_expression,
        $.binary_expression,
        $.parenthesized_value,
        $.grid_value,
        $.important,
        alias("\\0/", $.escape_sequence),
      ),

    // <length>, <color>#
    _syntax: _ => /<[a-zA-Z-]+>[+#]?/,

    _unicode_range: _ => /[uU]\+[0-9a-fA-F?]+(-[0-9a-fA-F]+)?/,

    color_value: _ => seq("#", token.immediate(prec(1, /[0-9a-fA-F]{3,8}/))),

    integer_value: $ => seq(/[-+]?\d+/, optional($.unit)),

    float_value: $ => seq(token(/[-+]?(\d*\.\d+([eE][-+]?\d+)?|\d+[eE][-+]?\d+)/), optional($.unit)),

    unit: _ => token.immediate(/[a-zA-Z]+|%/),

    important: _ => /!\s*[iI][mM][pP][oO][rR][tT][aA][nN][tT]/,

    // @a, @@a
    variable: _ => /@@?[a-zA-Z0-9_\u{A0}-\u{10FFFF}-]+/u,

    // $color, the value of a property
    property_value: _ => /\$@?[a-zA-Z_-][a-zA-Z0-9_-]*/,

    // @config[@a][b], .mixin(1)[@result], @rules()[]
    lookup_expression: $ =>
      prec(
        1,
        seq(
          choice($.variable, $.mixin_call),
          repeat1($._subscript),
        ),
      ),

    _subscript: $ =>
      seq(token.immediate("["), optional(choice($.variable, $.property_value, $.identifier)), "]"),

    mixin_call: $ =>
      choice(
        prec.right(seq($.mixin_name, optional(alias($._mixin_arguments, $.arguments)))),
        seq($.variable, alias($._call_arguments, $.arguments)),
      ),

    parenthesized_value: $ => seq("(", repeat1(choice($._value, ":", ",", ";", "and", "or", "not")), ")"),

    grid_value: $ => seq("[", repeat(choice($._value, ",")), "]"),

    unary_expression: $ =>
      prec(3, seq("-", choice($.variable, $.property_value, $.parenthesized_value, $.call_expression, $.lookup_expression))),

    binary_expression: $ =>
      choice(
        prec.left(1, seq($._value, choice("=", "<", ">", "<=", ">=", "=<", "=="), $._value)),
        prec.left(2, seq($._value, choice(alias($._plus, "+"), alias($._minus, "-")), $._value)),
        prec.left(3, seq($._value, choice("*", "/", "./"), $._value)),
      ),

    call_expression: $ =>
      choice(
        seq(alias("url", $.function_name), alias($._url, $.arguments)),
        seq(
          alias(choice($.identifier, $._percent, /progid:[a-zA-Z.]+/), $.function_name),
          alias($._call_arguments, $.arguments),
        ),
      ),

    _percent: _ => token(prec(-1, "%")),

    _call_arguments: $ => seq(token.immediate("("), args($), ")"),

    // url(a/@{b}.png)
    _url: $ =>
      seq(token.immediate("("), optional(choice($._string, $.variable, alias($._address, $.plain_value))), ")"),

    _address: $ =>
      seq(
        choice(token(prec(2, /[^\s"'()@\\~]([^"'()@\\]|@[^{\s"'()]|\\.)*/)), $.interpolation),
        repeat(choice(token.immediate(prec(2, /([^"'()@\\]|@[^{\s"'()]|\\.)+/)), $._interpolation_part)),
      ),

    // 1px solid, @a: 1, @rest..., { color: red } and #(@key, @value) { ... }
    argument: $ =>
      choice(
        prec(1, seq(optional(seq($.variable, ":")), repeat1($._argument_value))),
        seq(optional($.variable), "..."),
        seq(choice("#", "."), alias($._mixin_arguments, $.parameters), $.block),
      ),

    // The conditions of `if` are values too: if((@a) and (@b), 1, 2)
    _argument_value: $ => choice($._value, $.block, alias($._syntax, $.plain_value), alias($._percent, $.unit), ":", "and", "or", "not"),

    // Strings

    _string: $ => choice($.string_value, $.escaped_value),

    string_value: $ =>
      choice(
        seq('"', repeat(choice(alias(token.immediate(prec(2, /([^\\"@$]|[@$][^\\"{@$])+|[@$]/)), $.string_content), $.escape_sequence, $._interpolation_part)), token.immediate('"')),
        seq("'", repeat(choice(alias(token.immediate(prec(2, /([^\\'@$]|[@$][^\\'{@$])+|[@$]/)), $.string_content), $.escape_sequence, $._interpolation_part)), token.immediate("'")),
      ),

    // ~"as it is", and a list: ~(1, 2)
    escaped_value: $ => prec(1, seq("~", choice($.string_value, $.javascript_value, $.parenthesized_value))),

    javascript_value: _ => /`[^`]*`/,

    escape_sequence: _ => token(seq("\\", choice(/[0-9a-fA-F]{1,6}\s?/, /[^0-9a-fA-F\r\n]/, /\r?\n/))),

    // Names

    // a-@{b}-c, in one word
    _name: $ => prec.right(seq(choice($.identifier, alias("url", $.identifier), $.escape_sequence, $.interpolation), repeat($._name_part))),

    _name_part: $ =>
      choice(alias(token.immediate(/[a-zA-Z0-9-_\u{A0}-\u{10FFFF}]+/u), $.identifier), alias($._escape_part, $.escape_sequence), $._interpolation_part),

    _escape_part: _ => token.immediate(seq("\\", choice(/[0-9a-fA-F]{1,6}\s?/, /[^0-9a-fA-F\r\n]/))),

    identifier: _ => name,

    // @{a}, ${a}
    interpolation: $ => seq(choice("@{", "${"), $._interpolated),

    _interpolation_part: $ => alias($._immediate_interpolation, $.interpolation),

    _immediate_interpolation: $ =>
      seq(choice(alias(token.immediate("@{"), "@{"), alias(token.immediate("${"), "${")), $._interpolated),

    _interpolated: $ => seq(alias(/[a-zA-Z0-9_-]+/, $.variable), repeat($._subscript), "}"),

    // Comments

    js_comment: _ => token(prec(1, seq("//", /.*/))),

    comment: _ => token(seq("/*", /[^*]*\*+([^/*][^*]*\*+)*/, "/")),
  },
});
