module.exports = grammar(upstream, {
  name: "sway",

  rules: {
    // asm(ptr: (a.ptr(), a.len())) { … }
    asm_parameter: $ => seq(field("pattern", $._pattern), optional(seq(":", field("value", $._expression)))),
  },
});
