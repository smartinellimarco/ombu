// inherits: _cpp
// https://docs.nvidia.com/cuda/cuda-programming-guide/05-appendices/cpp-language-extensions.html

const three = sign => token(prec(1, seq(sign, /\s*/, sign, /\s*/, sign)));

module.exports = with_last(grammar(with_cpp_macros(upstream), {
  name: "cuda",

  rules: {
    _declaration_modifiers: ($, original) =>
      choice(
        original,
        $.launch_bounds,
        "__device__",
        "__forceinline__",
        "__global__",
        "__host__",
        "__noinline__",
        "__tile__",
        "__tile_global__",
      ),

    launch_bounds: $ =>
      seq("__launch_bounds__", "(", $.expression, repeat(seq(",", $.expression)), ")"),

    type_qualifier: (_, original) =>
      choice(original, "__constant__", "__grid_constant__", "__local__", "__managed__", "__shared__"),

    // `[] __device__(int a) {}`
    lambda_declarator: ($, original) => seq(repeat(choice("__device__", "__host__")), original),

    // `kernel<int><<<grid, block>>>(a, b)`
    call_expression: ($, original) =>
      choice(
        original,
        prec(
          15,
          seq(
            field("function", $.expression),
            $.kernel_call_syntax,
            field("arguments", $.argument_list),
          ),
        ),
      ),

    kernel_call_syntax: $ =>
      seq(alias(three("<"), "<<<"), $.expression, repeat(seq(",", $.expression)), alias(three(">"), ">>>")),
  },
}));
