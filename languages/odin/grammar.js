const CALL = 17;
const ASSIGNMENT = 1;
// Also `x: = 1`
const define = choice(":=", alias(token(/:[ \t]+=/), ":="));

module.exports = grammar(upstream, {
  name: "odin",

  externals: ($, original) => original.concat([$._body_open, $._recovering]),

  inline: ($, original) => original.concat([$._argument]),

  conflicts: ($, original) =>
    original.concat([
      [$.type, $.named_type],
      [$.type, $.named_type, $.struct],
      [$.type, $.struct],
    ]),

  rules: {
    // `(int, bool)`, where the first can also be a name: `(a, b: int)`
    type: ($, original) => choice($.identifier, prec.right(choice(...original.content.members.slice(1)))),

    calling_convention: _ => token(prec(1, /"[a-z][a-z0-9+\/_-]*"/)),

    procedure: $ =>
      prec.right(
        seq(
          "proc",
          optional($.calling_convention),
          $.parameters,
          optional(seq("->", optional($.tag), choice($.type, $.named_type), optional($.tag))),
          optional($.where_clause),
          optional($.tag),
          optional(choice(alias($._body, $.block), $.uninitialized)),
        ),
      ),

    _body: $ => seq(alias($._body_open, "{"), statements($), "}"),

    procedure_declaration: ($, original) =>
      choice(original, seq(optional($.attributes), $.expression, "::", optional($.tag), $.asm_procedure)),

    // asm(a: u64) -> (r: u64) [a -> r, #clobber %rcx] { add r, 1 }
    asm_procedure: $ =>
      seq(
        "asm",
        $.parameters,
        optional(seq("->", $.type)),
        optional(seq("[", optional(alias(/[^\s\[\]][^\[\]]*/, $.asm_binding)), "]")),
        "{",
        optional(alias(/[^\s{}][^{}]*/, $.asm_code)),
        "}",
      ),

    // make_map where MAP_ENABLED
    overloaded_procedure_declaration: $ =>
      seq(
        optional($.attributes),
        $.expression,
        "::",
        "proc",
        "{",
        optional(list(seq($.expression, optional(seq("where", $.expression))))),
        "}",
      ),

    struct_declaration: $ =>
      seq(
        optional($.attributes),
        $.expression,
        "::",
        "struct",
        optional($.polymorphic_parameters),
        repeat($._layout),
        optional($.where_clause),
        $._fields,
      ),

    struct_type: $ => seq("struct", optional($.polymorphic_parameters), repeat($._layout), $._fields),

    _fields: $ => seq("{", optional(list($.field)), "}"),

    // #align (16)
    _layout: $ => seq($.tag, optional(choice($.identifier, $.number, seq("(", $.expression, ")")))),

    // [dynamic; 4]int
    array_type: $ =>
      prec(
        1,
        seq(
          optional($.tag),
          "[",
          optional(choice(dynamic($), "^", seq(optional("$"), choice("?", $.expression)))),
          "]",
          optional($.type),
        ),
      ),

    struct: $ =>
      seq(
        optional(
          choice(
            seq("[", optional(choice(dynamic($), "^", "?", $.expression)), "]", $.type),
            seq(
              choice($.identifier, $.field_identifier),
              optional($._arguments),
            ),
            $.struct_type,
          ),
        ),
        "{",
        optional(list($.struct_field)),
        "}",
      ),

    struct_field: $ =>
      prec.right(
        seq(
          choice($.expression, $._procedure_type, $.array_type),
          optional(seq("=", choice($.expression, $._procedure_type))),
        ),
      ),

    const_declaration: ($, original) =>
      choice(original, seq(optional($.attributes), $.expression, "::", alias($._loose_condition, $.conditional_type))),

    // [3]f64 when DOUBLE else [3]f32
    _loose_condition: $ => seq($.array_type, "when", $.expression, "else", $.type),

    variable_declaration: $ =>
      seq(
        optional($.attributes),
        list($.expression),
        define,
        optional($.tag),
        list(choice($.expression, $.procedure)),
      ),

    import_declaration: $ =>
      seq(
        optional($.attributes),
        optional("foreign"),
        "import",
        optional(field("alias", $.identifier)),
        choice($.string, seq("{", list($.expression), "}")),
      ),

    // p: proc(x: int) -> int = proc(x: int) -> int { … }
    _param_type: $ =>
      seq(
        ":",
        optional($.tag),
        $.type,
        optional($.identifier),
        optional(seq("=", choice($.expression, $.procedure))),
      ),

    default_parameter: ($, original) =>
      choice(original, seq(optional($.tag), optional("using"), $.identifier, ":=", $._procedure_type)),

    // T == ^Node
    binary_expression: ($, original) =>
      choice(
        original,
        prec.left(6, seq(field("left", $.expression), field("operator", choice("==", "!=")), field("right", $.pointer_type))),
      ),

    assignment_statement: $ =>
      prec(
        ASSIGNMENT,
        seq(
          optional(seq($.attributes, optional($.tag))),
          list1($.expression),
          choice("=", define),
          optional($.tag),
          list1(choice($.expression, $.procedure)),
        ),
      ),

    label_statement: $ =>
      seq(
        $.expression,
        ":",
        optional($.tag),
        choice($.if_statement, $.for_statement, $.switch_statement, $.block),
      ),

    polymorphic_parameters: $ =>
      seq(
        "(",
        list(
          seq(
            seq(optional("$"), $.identifier),
            repeat(seq(",", optional("$"), $.identifier)),
            choice(seq(":", $.type, optional(seq("=", $.expression))), seq(":=", $.expression)),
          ),
        ),
        ")",
      ),

    update_statement: ($, original) =>
      choice(original, seq(list1($.expression), "%%=", list1($.expression))),

    // #simd[4]f32{1, 2, 3, 4}
    _tagged_struct: $ => prec.dynamic(-1, seq($.tag, $.struct)),

    // if ok do #partial switch …
    if_statement: ($, original) => with_tags($, original),
    else_if_clause: ($, original) => with_tags($, original),
    else_clause: ($, original) => with_tags($, original),
    when_statement: ($, original) => with_tags($, original),

    for_statement: ($, original) =>
      with_tags(
        $,
        choice(
          original,
          seq(
            "for",
            field("initializer", $.assignment_statement),
            ";",
            $._for_in_expression,
            field("consequence", choice($.block, seq("do", $.statement))),
          ),
        ),
      ),

    union_declaration: $ =>
      seq(
        optional($.attributes),
        $.expression,
        "::",
        "union",
        optional($.polymorphic_parameters),
        optional($.tag),
        optional($.where_clause),
        "{",
        optional(list($.type)),
        "}",
      ),

    union_type: $ => prec.right(seq("union", optional($.polymorphic_parameters), repeat($.tag), "{", list($.type), "}")),

    // map[#row_major matrix[3, 2]f32]int
    map_type: $ => prec.right(seq("map", "[", optional($.tag), $.type, "]", $.type)),

    // "a" and, over many lines, """a"""
    _string_literal: ($, original) =>
      choice(original, seq('"""', repeat(choice(alias($._long_content, $.string_content), $.escape_sequence)), '"""')),

    // `a` and ```a```
    _raw_string_literal: ($, original) =>
      choice(original, seq("```", optional(alias($._long_raw_content, $.string_content)), "```")),

    _long_raw_content: _ => token.immediate(prec(1, /([^`]|`[^`]|``[^`])+/)),

    _long_content: _ => token.immediate(prec(1, /([^"\\]|"[^"\\]|""[^"\\])+/)),

    number: ($, original) => choice(original, token(/0o[0-7_]+/)),

    tag: _ => token(/#[a-zA-Z_]\w*([ \t]*\([ \t]*\w*([ \t]*,[^()\n]*)?[ \t]*\))?/),

    call_expression: $ =>
      prec.left(
        CALL,
        seq(
          field("function", choice(seq($.tag, $.identifier), $._expression_no_tag, $.tag, $.array_type)),
          $._arguments,
        ),
      ),

    _arguments: $ => prec(CALL, seq("(", optional(list(field("argument", $._argument))), ")")),

    _argument: $ =>
      choice(
        $.expression,
        $.array_type,
        $.struct_type,
        $.pointer_type,
        $.procedure,
        $.named_argument,
        $._tagged_struct,
      ),

    named_argument: $ => seq($.expression, "=", choice($.expression, $.procedure, $._tagged_struct)),
  },
});

// The rule, where what is after a `do` can have a tag
function with_tags($, rule) {
  if (rule.content) return { ...rule, content: with_tags($, rule.content) };
  if (!rule.members) return rule;

  const members = rule.members.map((member) => with_tags($, member));
  const has_do = members.length > 0 && members[0].value === "do";

  return { ...rule, members: has_do ? [members[0], optional($.tag), ...members.slice(1)] : members };
}

function statements($) {
  return seq(repeat($._separator), repeat(seq(optional($.tag), $.statement, repeat1($._separator))), optional(seq(optional($.tag), $.statement)));
}

function dynamic($) {
  return seq("dynamic", optional(seq(";", optional("$"), $.expression)));
}

function list(rule) {
  return seq(list1(rule), optional(","));
}

function list1(rule) {
  return seq(rule, repeat(seq(",", rule)));
}
