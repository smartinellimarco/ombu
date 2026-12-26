// https://github.com/rescript-lang/rescript/blob/master/syntax/parser/res_core.ml

const list = rule => optional(seq(rule, repeat(seq(",", rule)), optional(",")));

module.exports = grammar(upstream, {
  name: "rescript",

  inline: ($, original) => original.concat([$._record_pattern_field]),

  conflicts: ($, original) =>
    original.concat([
      [$.jsx_expression, $.block],
    [$.block, $.record_pattern],
    [$.primary_expression, $.record_rest],
    [$.variant_pattern],
    [$.object_type_field, $.primary_expression],
    [$.functor_parameters, $._function_type_parameter_list, $.unit],
    [$.functor_parameter, $._non_function_inline_type],
    [$.block, $.record_type, $.record_pattern],
    [$.record_type, $.record_pattern],
    [$.primary_expression, $._mutation_lvalue],
    ]),

  reserved: {
    global: ($, original) => original.concat(["break", "continue"]),
  },

  rules: {
    // count$, x$1
    _identifier: _ => /[a-z_$][a-zA-Z0-9_'$]*/,
    module_identifier: _ => /[A-Z][a-zA-Z0-9_'$]*/,
    variant_identifier: _ => /[A-Z][a-zA-Z0-9_'$]*/,

    extension_identifier: ($, original) => choice(original, $._escape_identifier),

    // `${a}` alone is of what is written: `$a` is text
    template_substitution: $ => seq("${", $.expression, "}"),

    // let? Ok(a) = b
    let_declaration: $ =>
      seq(
        choice("export", "let", "let?"),
        optional("rec"),
        $.let_binding,
        repeat(seq("and", $.let_binding)),
      ),

    expression: ($, original) => choice(original, $.break_expression, $.continue_expression),
    break_expression: _ => "break",
    continue_expression: _ => "continue",

    // for (a, b) in 0 to 10 {}, for (a in 0 to 10) {}, for await a of b {}
    for_expression: $ =>
      seq("for", optional("await"), choice($._for_header, seq("(", $._for_header, ")")), $.block),
    _for_header: $ =>
      seq(
        field("pattern", $._pattern),
        choice(seq("in", $.expression, choice("to", "downto"), $.expression), seq("of", $.expression)),
      ),

    // a->f(b) := c
    _mutation_lvalue: ($, original) =>
      choice(original, $.call_expression, $.pipe_expression, $.parenthesized_expression),

    // try a catch { | _ => b } finally { c }
    try_expression: $ =>
      prec.right(
        seq(
          "try",
          $.expression,
          choice($.finally_clause, seq($._catch, optional($.finally_clause))),
        ),
      ),
    _catch: $ => seq("catch", "{", repeat(seq($.switch_match, optional($._semicolon))), "}"),
    finally_clause: $ => seq("finally", $.block),

    // dict{...a, "b": c, "d"}
    dict: $ => seq(alias($._dict_constructor, "dict"), "{", list(choice($.dict_entry, $.spread_element)), "}"),
    dict_entry: $ => seq($.string, optional(seq(":", $.expression))),
    dict_pattern_entry: $ => seq($.string, ":", optional("?"), $._pattern),

    // {a, b: ?c, ...rest}, {a, ...config<int> as rest}
    record_pattern: $ => seq("{", list(choice($._record_pattern_field, $.record_rest)), "}"),
    _record_pattern_field: $ =>
      seq(
        optional("?"),
        choice($.value_identifier, $.value_identifier_path),
        optional(seq(":", optional("?"), $._pattern)),
      ),
    record_rest: $ =>
      seq(
        "...",
        choice(
          $.value_identifier,
          seq(choice($.type_identifier, $.type_identifier_path, $.generic_type), "as", $.value_identifier),
        ),
      ),

    parenthesized_module_expression: $ =>
      seq("(", optional("await"), $.module_expression, optional($.module_type_annotation), ")"),
    module_type_of: $ =>
      prec.left(seq("module", "type", "of", optional("await"), choice($.module_expression, $.block))),
    module_unpack: $ => seq("unpack", "(", $.expression, optional($.module_type_annotation), ")"),

    // <custom-tag data-id="a">
    _jsx_identifier: $ =>
      alias(choice($.value_identifier, $.module_identifier, $._name_with_dashes), $.jsx_identifier),
    _jsx_attribute_name: $ => alias(choice($.value_identifier, $._name_with_dashes), $.property_identifier),
    _name_with_dashes: _ => /[a-zA-Z_][a-zA-Z0-9_'$]*(-[a-zA-Z0-9_'$]*)+/,

    _jsx_child: ($, original) =>
      choice(
        original,
        $.parenthesized_expression,
        $.unit,
        $.tuple,
        $.array,
        $.list,
        $.dict,
        $.variant,
        $.polyvar,
        $.extension_expression,
        $.module_pack,
        $.true,
        $.false,
        $.regex,
      ),
  },
});
