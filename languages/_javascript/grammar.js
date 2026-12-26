// What came to the language after its grammar, the same in JavaScript and TypeScript:
// https://github.com/tc39/proposal-explicit-resource-management
// https://github.com/tc39/proposal-defer-import-eval
// https://github.com/tc39/proposal-source-phase-imports
// https://github.com/tc39/proposal-import-attributes
// https://github.com/tc39/proposal-decorators

const PHASES = ["defer", "source"];

// What begins a statement is a name too in `{class: a}`
const STARTS = [
  "break", "class", "const", "continue", "delete", "do", "for", "function", "if", "import",
  "return", "switch", "throw", "try", "typeof", "var", "void", "while", "with",
];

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

// What a rule is, where each `name` can be `other` too
function either(rule, name, other) {
  return change(rule, it => (it.name === name ? choice(it, other) : it));
}

// What a rule is, with each piece of it changed by `f`
function change(rule, f) {
  const changed = f(rule);
  if (changed !== rule) return changed;

  if (rule.members) return { ...rule, members: rule.members.map(it => change(it, f)) };
  if (rule.content) return { ...rule, content: change(rule.content, f) };

  return rule;
}

const alone = $ => [
  [$.primary_expression, $._shorthand],
  [$.object, $.object_pattern, $._shorthand],
  [$.object, $.object_pattern, $._member],
  [$.object, $._member],
  [$.object, $.object_pattern, $._object],
  [$.statement_block, $._object],
  [$.object, $._object_pattern],
  [$.assignment_expression, $._pattern_with_default],
  [$.primary_expression, $._shorthand_pattern, $._shorthand],
  [$.object, $.object_pattern, $._shorthand_pattern, $._shorthand],
  [$.object, $.object_pattern, $._object_pattern, $._object],
  [$.object_pattern, $._object_pattern],
  [$.object_pattern, $._pattern_member],
  [$.object_assignment_pattern, $.assignment_expression, $._shorthand_pattern],
  [$._destructuring_pattern, $._pattern_with_default],
  [$.object_assignment_pattern, $._shorthand_pattern],
];

const modern = {
  // An attribute of a page has an object alone, or `...a`, an example the methods of a class with no class, and a
  // template a header whose body is of the page, or what a `const` of its own says: `{a} = b`
  program: ($, original) =>
    choice(
      original,
      prec.dynamic(1, alias($._object, $.object)),
      seq(choice($.spread_element, alias($._pattern_alone, $.assignment_expression)), $._semicolon),
      repeat1($._member_alone),
      $._header_alone,
    ),
  _pattern_alone: $ =>
    seq(field("left", alias($._object_pattern, $.object_pattern)), "=", field("right", $.expression)),
  _object_pattern: $ => seq("{", optional($._pattern_member), repeat(seq(",", optional($._pattern_member))), "}"),
  _pattern_member: $ =>
    choice(
      $.pair_pattern,
      $.rest_pattern,
      alias($._pattern_with_default, $.object_assignment_pattern),
      alias($._shorthand_pattern, $.shorthand_property_identifier_pattern),
    ),
  _pattern_with_default: $ =>
    prec.right(
      "assign",
      seq(
        field("left", choice(alias($._shorthand_pattern, $.shorthand_property_identifier_pattern), $.array_pattern)),
        "=",
        field("right", $.expression),
      ),
    ),
  _shorthand_pattern: $ => choice($.identifier, $._reserved_identifier),
  _member_alone: $ => $.method_definition,
  _header_alone: $ =>
    choice(
      alias($._if_alone, $.if_statement),
      alias($._else_alone, $.else_clause),
      alias($._while_alone, $.while_statement),
      alias($._for_alone, $.for_statement),
      alias($._for_in_alone, $.for_in_statement),
    ),
  _if_alone: $ => seq("if", field("condition", $.parenthesized_expression)),
  _else_alone: $ => seq("else", optional(alias($._if_alone, $.if_statement))),
  _while_alone: $ => seq("while", field("condition", $.parenthesized_expression)),
  _for_alone: $ =>
    seq(
      "for",
      "(",
      field(
        "initializer",
        choice($.lexical_declaration, $.variable_declaration, seq($._expressions, ";"), $.empty_statement),
      ),
      field("condition", choice(seq($._expressions, ";"), $.empty_statement)),
      field("increment", optional($._expressions)),
      ")",
    ),
  _for_in_alone: $ => seq("for", optional("await"), $._for_header),

  _object: $ => seq("{", optional($._member), repeat(seq(",", optional($._member))), "}"),
  _member: $ =>
    choice(
      $.pair,
      alias($._word_pair, $.pair),
      $.spread_element,
      $.method_definition,
      alias($._shorthand, $.shorthand_property_identifier),
    ),
  _word_pair: $ =>
    seq(field("key", alias(choice(...STARTS), $.property_identifier)), ":", field("value", $.expression)),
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

  // `export * from "a" with { type: "json" }`
  _from_clause: ($, original) => seq(original, optional($.import_attribute)),

  // `@(a[b])` and `@a.#b`
  decorator: $ =>
    seq(
      "@",
      choice(
        $.identifier,
        alias($.decorator_member_expression, $.member_expression),
        alias($.decorator_call_expression, $.call_expression),
        $.parenthesized_expression,
      ),
    ),
  decorator_member_expression: $ =>
    prec(
      "member",
      seq(
        field("object", choice($.identifier, alias($.decorator_member_expression, $.member_expression))),
        ".",
        field("property", choice($.private_property_identifier, alias($.identifier, $.property_identifier))),
      ),
    ),

  // `new new A()()`, and `new A()?.(b)`
  ...Object.fromEntries(
    ["call_expression", "member_expression", "new_expression", "subscript_expression"].map(rule => [
      rule,
      ($, original) => either(original, "primary_expression", $.new_expression),
    ]),
  ),

  // `{ ... }` and `f(...)` are what an example leaves out
  spread_element: $ => seq("...", optional($.expression)),
};

const jsx = {
  _jsx_child: ($, original) => choice(original, alias("&", $.jsx_text)),
  _jsx_string: $ => choice(jsx_string($, '"', /[^"&]+/), jsx_string($, "'", /[^'&]+/)),
};

const RESERVED = Object.values(upstream.grammar.reserved.global ?? {}).filter(word => word.value !== "default");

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
            seq(field("source", $.string), optional($.import_attribute)),
          ),
          $._semicolon,
        ),
      import_clause: $ =>
        choice(
          $.namespace_import,
          $.named_imports,
          seq(name($), optional(seq(",", choice($.namespace_import, $.named_imports)))),
        ),

      // `<label class="a" for="b">` and `import {default as a, if as b} from "c"`
      _jsx_attribute_name: ($, original) => choice(original, alias(choice(...RESERVED), $.property_identifier)),
      jsx_namespace_name: $ =>
        seq($._jsx_identifier, ":", choice($._jsx_identifier, alias(choice(...RESERVED), $.identifier))),
      _module_export_name: ($, original) => choice(original, alias(choice(...RESERVED), $.identifier)),

      // `<this.a/>` and `<a.default/>`
      nested_identifier: ($, original) =>
        choice(
          reserved("properties", original),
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
