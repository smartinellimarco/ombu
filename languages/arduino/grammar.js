// inherits: _cpp
// https://docs.arduino.cc/language-reference/

module.exports = with_last(grammar(with_cpp_macros(upstream), {
  name: "arduino",

  rules: {
    primitive_type: (_, original) => token(choice(original.content, "byte", "word")),

    type_qualifier: (_, original) => choice(original, "PROGMEM"),

    // `B0101`
    number_literal: (_, original) => choice(original, /B[01]{1,8}/),
  },
}));
