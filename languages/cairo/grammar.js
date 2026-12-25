// https://www.starknet.io/cairo-book/appendix-02-operators-and-symbols.html
// https://www.starknet.io/cairo-book/ch12-05-macros.html

// ($x:expr, $($rest:expr), *)
const tree = rule => choice(seq("(", repeat(rule), ")"), seq("[", repeat(rule), "]"), seq("{", repeat(rule), "}"));

const repetition = rule => seq("$", "(", repeat(rule), ")", optional(","), choice("*", "+", "?"));

const suffix = /_([ui](8|16|32|64|128)|usize|u256|felt252)/;

const change_names = (rule, change) => {
  const { content, members, name, type } = rule;

  return type === "FIELD" && name === "name"
    ? { ...rule, content: change(content) }
    : {
        ...rule,
        ...(content && { content: change_names(content, change) }),
        ...(members && { members: members.map(it => change_names(it, change)) }),
      };
};

// fn $name() {}
const with_variable_as_name = names =>
  Object.fromEntries(
    names.map(name => [name, ($, original) => change_names(original, it => choice(it, $.metavariable))]),
  );

module.exports = grammar(upstream, {
  name: "cairo",

  word: $ => $.identifier,

  rules: {
    // The last expression needs no `;`, as the one of a block: what a macro has is just that.
    // expose!(let a = 1;)
    source_file: ($, original) => seq(original, optional(choice($.expression, alias($.block_of_macro, $.block)))),
    block_of_macro: $ => seq("(", repeat1($.let_declaration), ")"),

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

    ...with_variable_as_name([
      "const_item", "enum_item", "field_declaration", "function", "mod_item", "struct_item", "trait_item", "type_item",
    ]),

    impl_item: ($, original) =>
      seq(...original.members.map(it => (it.name === "identifier" ? choice(it, $.metavariable) : it))),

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
