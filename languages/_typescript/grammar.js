// inherits: _javascript

// `a<typeof import("b")>()` isn't known to have types until its `(`
const UNKNOWN_YET = [
  ["call_expression", "_type_query_call_expression"],
  ["call_expression", "_type_query_call_expression_in_type_annotation"],
  ["member_expression", "_type_query_member_expression_in_type_annotation"],
];

const typescript = dialect =>
  grammar(upstream, {
    name: dialect,

    // Never there: what the scanner knows a pattern alone by
    externals: ($, original) => [...original, $._pattern_alone_here],

    precedences: ($, original) => [
      ...original.filter(
        names =>
          !UNKNOWN_YET.some(([a, b]) => names[0].name === a && names[1].name === b) &&
          !names.includes("binary"),
      ),
      ["call", "instantiation", "unary", $.await_expression, $.arrow_function],
      [$.lookup_type, $.array_type, $.readonly_type, $.type],
      [
        $.intersection_type,
        $.union_type,
        $.conditional_type,
        $.function_type,
        $.constructor_type,
        "binary_relation",
        $.type_predicate,
      ],
    ],

    conflicts: ($, original) => [
      ...original,
      ...alone($),
      [$.primary_expression, $._modifier],
      [$.primary_expression, $._object_method],
      ...UNKNOWN_YET.map(names => names.map(name => $[name])),
      [$._property_name, $._parameter_alone],
      [$.export_statement, $.object_assignment_pattern, $.assignment_expression, $._shorthand_pattern],
      [$.lexical_declaration, $.primary_type],
      [$.assignment_expression, $.primary_type],
      [$.assignment_expression, $.literal_type],
      [$.assignment_expression, $.predefined_type],
      [$.statement_block, $.object, $.object_type],
      [$.empty_statement, $.object_type],
      [$.primary_expression, $.method_signature, $._object_method],
      [$.primary_expression, $.method_signature, $.property_signature, $.index_signature],
      [$.method_signature, $.ambient_declaration, $.property_signature, $.index_signature],
      [$.statement, $.object_type],
      [$.primary_expression, $.index_signature],
    ],

    // So that a word before a name is one of these or the name by what follows it
    inline: ($, original) => [...original, $._modifiers, $._abstract],

    rules: {
      ...modern,

      // Besides, what a template declares: `{a}: T = b`, `a?: T`, `<T extends A>`
      _object_pattern: $ =>
        seq(
          "{",
          optional($._pattern_member),
          repeat(seq(",", optional($._pattern_member))),
          optional($._pattern_alone_here),
          "}",
        ),
      program: ($, original) =>
        choice(
          modern.program($, original),
          seq(choice(alias($._parameter_alone, $.required_parameter), $.type_parameters), $._semicolon),
        ),
      _parameter_alone: $ =>
        prec.dynamic(
          1,
          seq(
            field("pattern", choice($.identifier, alias($._object_pattern, $.object_pattern), $.array_pattern)),
            choice(seq("?", field("type", optional($.type_annotation))), field("type", $.type_annotation)),
            optional($._initializer),
          ),
        ),

      _reserved_identifier: ($, original) => choice(modern._reserved_identifier($, original), "abstract", "out"),

      _resource: $ =>
        seq(field("name", $.identifier), field("type", optional($.type_annotation)), $._initializer),

      declaration: ($, original) => choice(original, $.using_declaration),
      _for_header: ($, original) =>
        choice(
          original,
          seq(
            "(",
            field("kind", choice("using", seq("await", "using"))),
            field("left", choice($.identifier, alias("of", $.identifier))),
            field("operator", "of"),
            field("right", $._expressions),
            ")",
          ),
        ),
      // In `a && !b!.c` it is `b` that isn't null
      non_null_expression: $ => prec.left("member", seq(choice($.primary_expression, $.new_expression), "!")),
      // `readonly A[] | B` is `(readonly A[]) | B`, and `keyof readonly A[]`
      readonly_type: $ => seq("readonly", choice($.primary_type, $.readonly_type)),
      index_type_query: $ => seq("keyof", choice($.primary_type, $.readonly_type)),
      // They bind as `<` does: `a && b as C` is `a && (b as C)`
      as_expression: $ => prec.left("binary_relation", seq($.expression, "as", choice("const", $.type))),
      satisfies_expression: $ => prec.left("binary_relation", seq($.expression, "satisfies", $.type)),
      assignment_expression: $ =>
        prec.right(
          "assign",
          seq(
            field("left", choice($.parenthesized_expression, $._lhs_expression)),
            "=",
            field("right", $.expression),
          ),
        ),

      import_statement: $ =>
        seq(
          "import",
          optional(choice("type", "typeof", ...PHASES)),
          choice(
            seq($.import_clause, $._from_clause),
            $.import_require_clause,
            seq(field("source", $.string), optional($.import_attribute)),
          ),
          $._semicolon,
        ),
      _import_identifier: $ => choice(name($), alias("type", $.identifier)),

      export_statement: ($, original) =>
        choice(
          original,
          seq("export", "type", choice("*", $.namespace_export), $._from_clause, $._semicolon),
        ),
      export_specifier: $ =>
        seq(
          optional(choice("type", "typeof")),
          field("name", $._exported),
          optional(seq("as", field("alias", $._exported))),
        ),
      _exported: $ => choice($._module_export_name, alias("type", $.identifier)),

      // The words before the name of a member go in any order
      _modifiers: $ =>
        repeat1(
          choice(
            "declare",
            $.accessibility_modifier,
            "static",
            $.override_modifier,
            "readonly",
            "accessor",
          ),
        ),
      _abstract: $ => seq("abstract", optional($._modifiers)),
      public_field_definition: $ =>
        seq(
          repeat(field("decorator", $.decorator)),
          optional($._modifiers),
          optional($._abstract),
          field("name", $._property_name),
          optional(choice("?", "!")),
          field("type", optional($.type_annotation)),
          optional($._initializer),
        ),
      property_signature: $ =>
        seq(
          optional($._modifiers),
          field("name", $._property_name),
          optional("?"),
          field("type", optional($.type_annotation)),
        ),
      method_signature: $ => seq(optional($._modifiers), method($)),
      method_definition: $ =>
        prec.left(seq(optional($._modifiers), method($), field("body", $.statement_block))),
      abstract_method_signature: $ => seq(optional($._modifiers), $._abstract, method($)),

      _member_alone: $ =>
        choice(
          alias($._method_alone, $.method_definition),
          seq(alias($._field_alone, $.public_field_definition), $._semicolon),
        ),
      _method_alone: $ =>
        seq(repeat(field("decorator", $.decorator)), repeat($._modifier), $._object_method),
      // With nothing before its name it's an assignment
      _field_alone: $ =>
        seq(
          choice(
            seq(repeat1(field("decorator", $.decorator)), repeat($._modifier)),
            repeat1($._modifier),
          ),
          field("name", $._property_name),
          optional(choice("?", "!")),
          field("type", optional($.type_annotation)),
          optional($._initializer),
        ),
      _modifier: $ => choice($.accessibility_modifier, "static", $.override_modifier, "readonly"),

      // An object has no such words
      object: ($, original) => put($, original, "method_definition", "_object_method"),
      _member: $ => put($, modern._member($), "method_definition", "_object_method"),
      _object_method: $ => prec.left(seq(method($), field("body", $.statement_block))),

      index_signature: $ =>
        seq(
          choice(optional($._modifiers), seq(field("sign", choice("-", "+")), "readonly")),
          "[",
          choice(
            seq(
              field("name", choice($.identifier, alias($._reserved_identifier, $.identifier))),
              ":",
              field("index_type", $.type),
            ),
            $.mapped_type_clause,
          ),
          "]",
          field(
            "type",
            choice(
              $.type_annotation,
              $.omitting_type_annotation,
              $.adding_type_annotation,
              $.opting_type_annotation,
            ),
          ),
        ),

      // `a\`${b}`
      template_literal_type: ($, original) => either(original, "template_type", $.escape_sequence),

      // `import("a").B<C>`
      generic_type: ($, original) =>
        choice(
          original,
          prec(
            "call",
            seq(
              field("name", alias($._type_query_member_expression_in_type_annotation, $.member_expression)),
              field("type_arguments", $.type_arguments),
            ),
          ),
        ),

      type_parameter: $ =>
        seq(
          repeat(choice("const", "in", "out")),
          field("name", choice($._type_identifier, alias("out", $.type_identifier))),
          field("constraint", optional($.constraint)),
          field("value", optional($.default_type)),
        ),
    },
  });

// `kind` is `rule` inside of another, with the same name in the tree
const put = ($, inside, kind, rule) => {
  const { content, members } = inside;

  if (inside.name === kind) {
    return alias($[rule], $[kind]);
  }

  return {
    ...inside,
    ...(content && { content: put($, content, kind, rule) }),
    ...(members && { members: members.map(it => put($, it, kind, rule)) }),
  };
};

const method = $ =>
  seq(
    optional("async"),
    optional(choice("get", "set", "*")),
    field("name", $._property_name),
    optional("?"),
    $._call_signature,
  );
