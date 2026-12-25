// inherits: _cpp,_objc

module.exports = with_last(grammar(with_objc(with_cpp_macros(upstream)), {
  name: "objcpp",

  conflicts: ($, original) => [
    ...original,
    [$.explicit_object_parameter_declaration, $.expression],
    [$._lambda_capture_identifier, $.attribute],
    [$._class_name, $._method],
  ],

  rules: {},
}));
