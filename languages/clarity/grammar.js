// https://docs.stacks.co/reference/clarity
const enclosed = (...rules) => seq("(", ...rules, ")");

module.exports = grammar(upstream, {
  name: "clarity",

  rules: {
    // What it gives can be a name: (define-public (a) ERR-B)
    public_function: $ => enclosed("define-public", $.function_signature, repeat1($._parameter)),
    private_function: $ => enclosed("define-private", $.function_signature, repeat1($._parameter)),
    read_only_function: $ => enclosed("define-read-only", $.function_signature, repeat1($._parameter)),

    let_expression: $ =>
      enclosed(field("operator", "let"), $.local_bindings, repeat1($._parameter)),
    local_bindings: $ => enclosed(repeat($.local_binding)),

    // (map + a b)
    _parameter: ($, original) => choice(original, $.native_identifier),

    // Types. A trait can be in any of them.

    trait_definition: $ => enclosed("define-trait", $.identifier, $.trait_functions),
    trait_functions: $ => enclosed(repeat($.function_signature_for_trait)),
    function_signature_for_trait: $ => enclosed($.identifier, $.parameter_types, $.parameter_type),
    parameter_types: $ => enclosed(repeat($.parameter_type)),
    optional_type: $ => enclosed("optional", $.parameter_type),
    response_type: $ => enclosed("response", $.parameter_type, $.parameter_type),

    // Literals

    int_lit: _ => /-?\d+/,
    standard_principal_lit: _ => /'[A-Z0-9]+/,
    buffer_lit: _ => /0x[a-fA-F0-9]*/,

    ascii_string_lit: $ => seq('"', repeat(choice($._string_text, $.escape_sequence)), '"'),
    utf8_string_lit: $ => seq('u"', repeat(choice($._string_text, $.escape_sequence)), '"'),
    _string_text: _ => token.immediate(prec(1, /[^"\\]+/)),
    escape_sequence: _ => token.immediate(/\\(u\{[0-9a-fA-F]+\}|.|\r?\n)/),

    // A trait is between `<` and `>`
    identifier: _ => /[a-zA-Z_]([a-zA-Z0-9_?!+<=\/*-]|->)*/,
  },
});
