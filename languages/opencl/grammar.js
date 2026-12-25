// inherits: _c
// https://registry.khronos.org/OpenCL/specs/3.0-unified/html/OpenCL_C.html

const SCALARS = ["half", "uchar", "ushort", "uint", "ulong"];
const VECTORS = ["char", "uchar", "short", "ushort", "int", "uint", "long", "ulong", "half", "float", "double"];
const OTHERS = [
  "cl_mem_fence_flags", "clk_event_t", "event_t", "ndrange_t", "queue_t", "reserve_id_t", "sampler_t",
  ...["1d", "1d_array", "1d_buffer", "2d", "2d_array", "2d_array_depth", "2d_depth", "3d"].map(it => `image${it}_t`),
];

const both = (...names) => choice(...names.flatMap(it => [it, `__${it}`]));

module.exports = with_last(grammar(with_macros(upstream), {
  name: "opencl",

  rules: {
    _declaration_modifiers: ($, original) => choice(original, $.function_qualifier),

    function_qualifier: _ => both("kernel"),

    type_qualifier: ($, original) =>
      choice(
        original,
        both("global", "local", "constant", "private", "generic"),
        both("read_only", "write_only", "read_write"),
        "pipe",
      ),

    primitive_type: (_, original) =>
      token(
        choice(
          original.content,
          ...SCALARS,
          ...OTHERS,
          ...VECTORS.flatMap(it => [2, 3, 4, 8, 16].map(n => `${it}${n}`)),
        ),
      ),

    // #include M2S(INCLUDE_PATH/a.h)
    preproc_include: ($, original) =>
      change_inside(original, it =>
        it.name === "path" ? choice(it, field("path", alias(/[a-zA-Z_]\w*\([^)\n]*\/[^)\n]*\)/, $.system_lib_string))) : it,
      ),
  },
}));
