// https://www.starknet.io/cairo-book/appendix-02-operators-and-symbols.html
// https://www.starknet.io/cairo-book/ch12-05-macros.html

// ($x:expr, $($rest:expr), *)
const tree = rule => choice(seq("(", repeat(rule), ")"), seq("[", repeat(rule), "]"), seq("{", repeat(rule), "}"));

const repetition = rule => seq("$", "(", repeat(rule), ")", optional(","), choice("*", "+", "?"));

const suffix = /_([ui](8|16|32|64|128)|usize|u256|felt252)/;

module.exports = grammar(upstream, {
  name: "cairo",

  word: $ => $.identifier,

  rules: {
    _declaration_statement: ($, original) => choice(original, $.macro_definition),

    // let Some(x) = next() else { return; };
    let_declaration: $ =>
      seq(
        "let",
        optional($.mutable_specifier),
        field("pattern", $._pattern),
        optional(seq(":", field("type", $._type))),
        optional(seq("=", field("value", $.expression), optional(seq("else", field("alternative", $.block))))),
        ";",
      ),

    // if x && let Some(y) = z && y > 0 {}
    _condition: ($, original) => choice(original, $.let_chain),

    let_chain: $ => {
      const part = choice($.expression, $.let_condition);

      return prec.left(
        3,
        choice(seq($.let_condition, "&&", part), seq($.expression, "&&", $.let_condition), seq($.let_chain, "&&", part)),
      );
    },

    // ByteArray { data }
    struct_expression: ($, original) =>
      choice(
        original,
        prec(-1, seq(field("name", alias("ByteArray", $.type_identifier)), field("body", $.field_initializer_list))),
      ),

    // impl A<> of B
    type_parameters: ($, original) => choice(original, seq("<", ">")),

    macro_definition: $ =>
      seq(
        optional($.visibility_modifier),
        "macro",
        field("name", $.identifier),
        "{",
        repeat(seq($.macro_rule, ";")),
        optional($.macro_rule),
        "}",
      ),

    macro_rule: $ => seq(field("left", $.token_tree_pattern), "=>", field("right", alias($.delim_token_tree, $.token_tree))),

    token_tree_pattern: $ => tree($._token_pattern),

    _token_pattern: $ =>
      choice($.token_tree_pattern, $.token_repetition_pattern, $.token_binding_pattern, $._non_delim_token),

    token_binding_pattern: $ => seq(field("name", $.metavariable), ":", field("type", $.fragment_specifier)),

    token_repetition_pattern: $ => repetition($._token_pattern),

    fragment_specifier: _ => choice("expr", "ident"),

    // A `$` by itself is nothing
    _non_delim_token: $ => $._non_special_token,

    _delim_tokens: ($, original) => choice(original, $.token_repetition, $.metavariable),

    token_repetition: $ => repetition($._delim_tokens),

    // The body of a macro is read again as code
    _path: ($, original) => choice(original, $.metavariable),

    _type: ($, original) => choice(original, $.metavariable),

    _pattern: ($, original) => choice(original, $.metavariable),

    expression_except_range: ($, original) => choice(original, $.metavariable),

    _expression_ending_with_block: ($, original) => choice(original, $.token_repetition),

    // 0x10_u8
    numeric_literal: _ => token(seq(/[0-9][0-9_]*|0x[0-9a-fA-F_]+|0b[01_]+|0o[0-7_]+/, optional(suffix))),

    // 'a\x05b'_u8
    shortstring_literal: _ => token(seq("'", /([^'\\]|\\.)*/, "'", optional(suffix))),

    metavariable: _ => /\$[a-zA-Z_]\w*/,
  },
});
