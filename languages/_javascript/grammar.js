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

const modern = {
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

  _jsx_child: ($, original) => choice(original, alias("&", $.jsx_text)),
  _jsx_string: $ => choice(jsx_string($, '"', /[^"&]+/), jsx_string($, "'", /[^'&]+/)),
};
