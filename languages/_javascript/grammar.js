// What came to the language after its grammar, the same in JavaScript and TypeScript:
// https://github.com/tc39/proposal-explicit-resource-management
// https://github.com/tc39/proposal-defer-import-eval
// https://github.com/tc39/proposal-source-phase-imports
// https://github.com/tc39/proposal-decorators

const PHASES = ["defer", "source"];

const name = $ => choice($.identifier, ...PHASES.map(phase => alias(phase, $.identifier)));

// An `&` that begins no reference is only an `&`
const jsx_string = ($, quote, text) =>
  seq(
    quote,
    repeat(
      choice(
        alias(token.immediate(prec(1, text)), $.string_fragment),
        alias(token.immediate("&"), $.string_fragment),
        $.html_character_reference,
      ),
    ),
    quote,
  );

const alone = $ => [
  [$.primary_expression, $._shorthand],
  [$.object, $.object_pattern, $._shorthand],
  [$.object, $.object_pattern, $._member],
  [$.object, $._member],
  [$.object, $.object_pattern, $._object],
  [$.statement_block, $._object],
];

const modern = {
  // An attribute of a page has an object alone, and an example the methods of a class with no class
  program: ($, original) => choice(original, prec.dynamic(1, alias($._object, $.object)), repeat1($._member_alone)),
  _member_alone: $ => $.method_definition,

  _object: $ => seq("{", optional($._member), repeat(seq(",", optional($._member))), "}"),
  _member: $ =>
    choice(
      $.pair,
      $.spread_element,
      $.method_definition,
      alias($._shorthand, $.shorthand_property_identifier),
    ),
  _shorthand: $ => choice($.identifier, $._reserved_identifier),

  // Words that are names anywhere else
  _reserved_identifier: ($, original) => choice(original, "using", "accessor"),

  meta_property: ($, original) => choice(original, seq("import", ".", choice(...PHASES))),

  // `using [a]` is an element of `using`
  using_declaration: $ =>
    seq(
      field("kind", choice("using", seq("await", "using"))),
      alias($._resource, $.variable_declarator),
      repeat(seq(",", alias($._resource, $.variable_declarator))),
      $._semicolon,
    ),
  _resource: $ => seq(field("name", $.identifier), $._initializer),

  // `{ ... }` and `f(...)` are what an example leaves out
  spread_element: $ => seq("...", optional($.expression)),
};

const jsx = {
  _jsx_child: ($, original) => choice(original, alias("&", $.jsx_text)),
  _jsx_string: $ => choice(jsx_string($, '"', /[^"&]+/), jsx_string($, "'", /[^'&]+/)),
};

const javascript = dialect =>
  grammar(upstream, {
    name: dialect,

    conflicts: ($, original) => [
      ...original,
      ...alone($),
    ],

    rules: {
      ...modern,

      import_statement: $ =>
        seq(
          "import",
          choice(
            seq(optional(choice(...PHASES)), $.import_clause, $._from_clause),
            field("source", $.string),
          ),
          optional($.import_attribute),
          $._semicolon,
        ),
      import_clause: $ =>
        choice(
          $.namespace_import,
          $.named_imports,
          seq(name($), optional(seq(",", choice($.namespace_import, $.named_imports)))),
        ),

      // `<this.a/>`
      nested_identifier: ($, original) =>
        choice(
          original,
          prec(
            "member",
            seq(field("object", $.this), ".", field("property", alias($.identifier, $.property_identifier))),
          ),
        ),

      field_definition: $ =>
        seq(
          repeat(field("decorator", $.decorator)),
          optional("static"),
          optional("accessor"),
          field("property", $._property_name),
          optional($._initializer),
        ),
    },
  });
