// What a macro writes between the pieces it repeats
const SEPARATORS = [",", ";", "|", "||", "&", "&&", "=>", "::", ":", ".", "="];

const NAMED = [
  "captured_pattern", "const_parameter", "enum_variant", "generic_pattern", "mod_item", "tuple_struct_pattern",
];

// What a word of a macro can be the first of
const ONE_OF_RUST = [
  "_expression_except_range", "_macro_name", "array_expression", "async_block", "attribute_item",
  "become_expression", "bracketed_type", "break_expression", "closure_parameters", "const_block", "const_item",
  "continue_expression", "empty_statement", "enum_item", "extern_crate_declaration", "extern_modifier",
  "for_expression", "function_modifiers", "gen_block", "if_expression", "impl_item", "inner_attribute_item",
  "label", "let_declaration", "loop_expression", "macro_definition", "match_expression", "mod_item",
  "range_expression", "reference_expression", "return_expression", "scoped_identifier", "static_item",
  "struct_expression", "struct_item", "trait_item", "try_block", "type_item", "unary_expression", "union_item",
  "unsafe_block", "use_declaration", "visibility_modifier", "while_expression", "yield_expression",
];

const UNARY = 12;

module.exports = grammar(upstream, {
  name: "rust",

  // `# use a::b;` is a line of an example of the documentation that its reader doesn't see. `_text_start` is
  // never found: it tells the scanner that nothing was read yet.
  externals: ($, original) => [...original, $.hidden_line_marker, $._text_start, $._repetition_sign],

  // What a macro repeats can be between any two words: `fn a($($b: $c),*) {}`, `x $(+ $y)*`
  extras: ($, original) => [...original, $.hidden_line_marker, $.token_repetition],

  conflicts: ($, original) => [
    ...original,
    // What starts as Rust can be only words
    ...ONE_OF_RUST.map(rule => [$._non_delim_token, $[rule]]),
    [$._non_delim_token, $.associated_type, $.type_item],
    [$._non_delim_token, $.const_item, $.function_modifiers, $.impl_item],
    [$._non_delim_token, $.for_expression, $.for_lifetimes],
    [$._non_delim_token, $.foreign_mod_item, $.function_modifiers],
    [$._non_delim_token, $.function_item, $.function_signature_item],
    [$._non_delim_token, $.function_modifiers, $.gen_block],
    [$._non_delim_token, $.function_modifiers, $.impl_item],
    [$._non_delim_token, $.function_modifiers, $.impl_item, $.trait_item],
    [
      $._non_delim_token, $.generic_function, $.generic_type_with_turbofish, $.scoped_identifier,
      $.scoped_type_identifier_in_expression_position,
    ],
    [$._non_delim_token, $.impl_item, $.impl_restriction],
    [$._non_delim_token, $.trait_alias, $.trait_item],
    [$._bounds],
    [$._delim_tokens, $._macro_name],
    [$._delim_tokens, $.struct_expression],
    [$._expression_except_range, $._delim_tokens],
    [$._statement, $._delim_tokens],
    [$._statement, $._delim_tokens, $._macro_name],
    [$._statement, $._delim_tokens, $.struct_expression],
    [$._statement, $._expression_except_range],
    [$._statement, $._expression_except_range, $._delim_tokens],
    [$._statement, $._macro_name],
    [$._statement, $.struct_expression],
    [$.array_expression, $._tree],
    [$.block, $._tree_with_braces],
    [$.const_item, $.function_modifiers, $.impl_item],
    [$.declaration_list, $.generic_type_with_turbofish, $.scoped_identifier],
    [$.function_modifiers, $.gen_block],
    [$.function_modifiers, $.impl_item],
    [$.function_modifiers, $.impl_item, $.modified_bound],
    [$.function_modifiers, $.impl_item, $.trait_item],
    [$.function_modifiers, $.modified_bound],
    [$.generic_type_with_turbofish, $.generic_pattern],
    [$.macro_definition, $.token_tree_pattern],
    [$.macro_rule, $._token_pattern],
    [$.trait_bounds],
    [$.unit_expression, $._tree],
  ],

  rules: {
    // The last expression needs no `;`, as the one of a block: a piece of code can be just that. What a macro is
    // given or writes is one too, in its brackets, and when it isn't Rust it is any words.
    source_file: $ =>
      choice(
        seq(optional($._text_start), optional($.shebang), repeat($._statement), optional($._expression)),
        $._any_words,
      ),

    // It is a rule of its own because nothing looks at the precedence of the root.
    _any_words: $ => prec.dynamic(-100, alias($.delim_token_tree, $.token_tree)),

    token_repetition: $ =>
      seq(
        choice("$", alias($._repetition_sign, "#")),
        alias($.delim_token_tree, $.token_tree),
        optional(choice(...SEPARATORS)),
        choice("*", "+", "?", "+*", "++"),
      ),

    _tokens: ($, original) => without(original, "token_repetition"),
    _delim_tokens: ($, original) => choice(original, $.metavariable),
    _non_delim_token: $ => $._non_special_token,

    // The signs an expression can start with are as strong here as there, so that both are tried.
    _non_special_token: ($, original) =>
      choice(
        ...original.members.map(it => (it.type.startsWith("PREC") ? choice(...signs_of(it)) : it)),
        "$$", "become", "do", "dyn", "else", "extern", "in", "macro", "move", "ref", "try", "yield",
      ),

    // `$a`, the `#a` of `quote!`, and `${concat($a, _b)}`, a name made of others
    metavariable: $ => choice(/[$#][a-zA-Z_]\w*/, seq("${", repeat($._delim_tokens), "}")),

    // Words only in the places they are for, and names in any other
    _reserved_identifier: ($, original) =>
      choice(original, alias(choice("auto", "builtin", "pin", "safe", "yeet"), $.identifier)),

    // One with braces ends its statement, as a block does: `a! {} *b = c;`
    macro_invocation: $ => seq($._macro_name, "!", alias($._tree, $.token_tree)),
    macro_with_braces: $ => seq($._macro_name, "!", alias($._tree_with_braces, $.token_tree)),
    _macro_name: $ =>
      field("macro", choice($.scoped_identifier, $.identifier, $._reserved_identifier, $.metavariable)),
    delim_token_tree: $ => choice($._tree, $._tree_with_braces),
    _tree: $ => choice(seq("(", repeat($._delim_tokens), ")"), seq("[", repeat($._delim_tokens), "]")),
    _tree_with_braces: $ => seq("{", repeat($._delim_tokens), "}"),

    // `$a` can be a whole item,
    _declaration_statement: ($, original) =>
      choice(
        original,
        $.trait_alias,
        prec(2, alias($.macro_with_braces, $.macro_invocation)),
        prec.dynamic(-1, $.metavariable),
      ),
    _expression_ending_with_block: ($, original) =>
      choice(original, alias($.macro_with_braces, $.macro_invocation)),

    // and any name: `struct $a { $b: $c }`
    ...Object.fromEntries(
      NAMED.map(rule => [rule, ($, original) => either(original, "identifier", $.metavariable)]),
    ),
    _type_identifier: ($, original) => choice(original, $.metavariable),
    _field_identifier: ($, original) => choice(original, $.metavariable),
    _pattern: ($, original) =>
      choice(original, $.metavariable, alias($.macro_with_braces, $.macro_invocation)),
    _type: ($, original) =>
      choice(
        without(original, "metavariable"),
        alias($.generic_type_with_turbofish, $.generic_type),
        alias($.macro_with_braces, $.macro_invocation),
      ),
    type_parameters: ($, original) => choice(without(original, "metavariable"), seq("<", ">")),

    _expression_except_range: ($, original) =>
      choice(
        change(original, it => (it.name === "metavariable" ? prec.left(it) : it)),
        $.become_expression,
        $.yeet_expression,
        $.builtin_expression,
      ),

    // `safe fn a();` in an `extern`, `gen fn a() {}` and `final fn a() {}`
    function_modifiers: ($, original) => repeat1(choice(...original.content.members, "final", "gen", "safe")),

    static_item: ($, original) =>
      seq(optional(choice("safe", "unsafe")), either(original, "identifier", $.metavariable)),

    // `default const A: u8 = 1;`, which another `impl` can give again
    const_item: ($, original) => either(with_before(original, "const", "default"), "identifier", $.metavariable),
    type_item: ($, original) => with_before(original, "type", "default"),

    // `const impl<T> A for B<T> {}` and `default impl<T> A for B<T> {}`
    impl_item: ($, original) =>
      seq(
        optional($.visibility_modifier),
        optional("default"),
        optional("const"),
        change(original, it => (it.value === "!" ? choice(it, "const") : it)),
      ),

    // `pub impl(self) const unsafe auto trait A {}`: who can see it, and who can write an `impl` of it
    trait_item: ($, original) =>
      change(original, it => {
        if (it.value !== "unsafe") return it;

        return seq(optional($.impl_restriction), optional("const"), optional(it), optional("auto"));
      }),
    impl_restriction: $ => seq("impl", "(", choice($.self, $.super, $.crate, seq("in", $._path)), ")"),

    // `trait A = B + C;`
    trait_alias: $ =>
      seq(
        optional($.visibility_modifier),
        optional("const"),
        "trait",
        field("name", alias($.identifier, $.type_identifier)),
        field("type_parameters", optional($.type_parameters)),
        "=",
        field("bounds", alias($._bounds, $.trait_bounds)),
        optional($.where_clause),
        ";",
      ),

    trait_bounds: $ => seq(":", optional($._bounds)),
    _bounds: $ => seq($._bound, repeat(seq("+", $._bound)), optional("+")),
    _bound: $ => choice($._type, $.lifetime, $.higher_ranked_trait_bound, $.modified_bound, $.use_bounds),

    // `[const] A`, and `async Fn(u8) -> u8`
    modified_bound: $ =>
      seq(
        choice(seq("[", "const", "]"), "async", "const", seq("~", "const")),
        choice($._type, $.higher_ranked_trait_bound),
      ),

    bounded_type: ($, original) => either(original, "use_bounds", $.modified_bound),
    abstract_type: ($, original) => either(original, "bounded_type", choice($.modified_bound, $.metavariable)),
    dynamic_type: ($, original) => either(original, "function_type", choice($.modified_bound, $.metavariable)),

    // `a: u8 = 1`, and `A { .. }`, which takes those
    field_declaration: ($, original) =>
      seq(
        change(original, it => (it.name === "name" ? seq(optional("unsafe"), it) : it)),
        optional(seq("=", field("default", $._expression))),
      ),
    base_field_initializer: ($, original) => choice(original, ".."),

    // An attribute can be of one piece of a tuple or of a pattern
    tuple_expression: $ => {
      const piece = seq(repeat($.attribute_item), $._expression);

      return seq("(", repeat1(seq(piece, ",")), optional(piece), ")");
    },
    struct_pattern: ($, original) =>
      either(original, "field_pattern", seq(repeat1($.attribute_item), $.field_pattern)),

    // `A { 0: b }`
    field_pattern: ($, original) =>
      choice(original, seq(field("name", $.integer_literal), ":", field("pattern", $._pattern))),

    // `super let a = &b();`
    let_declaration: ($, original) => seq(optional($.super), original),

    // `&pin mut A`
    reference_type: ($, original) =>
      either(original, "mutable_specifier", seq("pin", choice("const", $.mutable_specifier))),
    reference_expression: ($, original) => change(original, it => (it.value === "raw" ? choice(it, "pin") : it)),

    become_expression: $ => prec.left(seq("become", $._expression)),
    yeet_expression: $ => prec.left(seq("do", "yeet", optional($._expression))),

    // `builtin # offset_of(A, b)`, which the macros of the standard library are of
    builtin_expression: $ => seq("builtin", "#", $.identifier, alias($.delim_token_tree, $.token_tree)),

    // `for<'a> |b: &'a u8| b` and `const || 1`
    closure_expression: ($, original) => prec(-1, seq(optional($.for_lifetimes), optional("const"), original)),
    gen_block: ($, original) => seq(optional("async"), original),

    // `A::<-1>`
    type_arguments: ($, original) =>
      choice(either(original, "_literal", $.negative_literal), seq(token(prec(1, "<")), ">")),

    // `<A as B>::C { d: 1 }`
    scoped_type_identifier_in_expression_position: ($, original) => either(original, "_path", $.bracketed_type),

    // `macro a($b:expr) { $b }`
    macro_definition: ($, original) =>
      choice(
        original,
        seq(
          optional($.visibility_modifier),
          "macro",
          field("name", choice($.identifier, $._reserved_identifier)),
          choice(
            seq(field("parameters", $.token_tree_pattern), field("body", $.token_tree)),
            seq("{", repeat(seq($.macro_rule, optional(choice(",", ";")))), "}"),
          ),
        ),
      ),
  },
});

// What a rule is with no `name` among its choices
function without(rule, name) {
  return change(rule, it => {
    if (!it.members?.some(member => member.name === name)) return it;

    return choice(...it.members.filter(member => member.name !== name));
  });
}

// What a rule is, where each `name` can be `other` too
function either(rule, name, other) {
  return change(rule, it => (it.name === name ? choice(it, other) : it));
}

// What a rule is, where `word` can come before each `sign`
function with_before(rule, sign, word) {
  return change(rule, it => (it.value === sign ? seq(optional(word), it) : it));
}

function signs_of(rule) {
  const strong = { "&": UNARY, "*": UNARY, "-": UNARY, "!": UNARY, "..": 1, "|": -1 };

  return rule.content.content.members.map(it => (it.value in strong ? prec(strong[it.value], it) : it));
}

// What a rule is, with each piece of it changed by `f`
function change(rule, f) {
  const changed = f(rule);
  if (changed !== rule) return changed;

  if (rule.members) return { ...rule, members: rule.members.map(it => change(it, f)) };
  if (rule.content) return { ...rule, content: change(rule.content, f) };

  return rule;
}
