// https://docs.godotengine.org/en/stable/tutorials/shaders/shader_reference/shading_language.html

module.exports = grammar(upstream, {
  name: "gdshader",

  rules: {
    // 1e-6, 1f
    float: _ => /[+-]?(?:(?:\d+\.\d*|\.\d+)(?:e[+-]?\d+)?f?|\d+e[+-]?\d+f?|\d+f)/i,

    // void f(const int a) { }
    parameter_declaration: ($, original) => seq(field("qualifier", optional("const")), original),

    // for (;;) if (a) b();
    for_statement: ($, original) => prec.right(original.content),

    // stencil_mode read, compare_equal, 1;
    render_mode_statement: ($, original) =>
      choice(
        original,
        seq("stencil_mode", $._stencil_mode, repeat(seq(",", $._stencil_mode)), ";"),
      ),

    _stencil_mode: $ => choice($._render_mode, $.integer),
  },
});
