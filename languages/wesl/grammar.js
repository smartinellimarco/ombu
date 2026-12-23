// What Naga and Bevy add to WGSL: numbers of 64 bits, the strings of `debugPrintf`, `#{NAME}` and
// `#NAME` for a value, and the `#import` of a file. And `_ = f();`, which WGSL has.
module.exports = grammar(upstream, {
  name: "wesl",

  rules: {
    decimal_int_literal: _ => choice(/0(l?[iu])?/, /[1-9][0-9]*(l?[iu])?/),

    hex_int_literal: _ => /0[xX][0-9a-fA-F]+(l?[iu])?/,

    _decimal_float_literal: _ =>
      choice(
        /0([fh]|lf)/,
        /[1-9][0-9]*([fh]|lf)/,
        /[0-9]*\.[0-9]+([eE][+-]?[0-9]+)?([fh]|lf)?/,
        /[0-9]+\.[0-9]*([eE][+-]?[0-9]+)?([fh]|lf)?/,
        /[0-9]+[eE][+-]?[0-9]+([fh]|lf)?/,
      ),

    string_literal: _ => /"([^"\\\n]|\\.)*"/,

    _literal: ($, original) => choice(original, $.string_literal, $.preproc_value),

    preproc_directive: _ => /#[ \t]*[a-z]\w*/,

    preproc_value: _ => choice(/#\{\s*\w+\s*\}[iuf]?/, /#[A-Z]\w*/),

    preproc_bevy_import: ($, original) =>
      choice(original, seq("#import", $.string_literal, "::", $._import_content)),

    // `override fn bevy_pbr::lighting::point_light()`
    function_header: ($, original) =>
      choice(
        original,
        seq(
          "override",
          "fn",
          $.ident_path,
          field("name", $._ident),
          "(",
          field("parameters", optional($.param_list)),
          ")",
          optional(seq("->", repeat($.attribute), field("return_type", $.type_specifier))),
        ),
      ),

    assignment_statement: ($, original) =>
      choice(original, seq(field("left", "_"), field("operator", "="), field("right", $._expression))),
  },
});
