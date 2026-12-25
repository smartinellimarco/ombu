// inherits: _cpp,_objc

module.exports = with_last(grammar(with_objc(with_cpp_macros(upstream)), {
  name: "objcpp",

  conflicts: ($, original) => [
    ...original,
    [$._function_declarator_seq, $._attribute],
    [$._declaration_modifiers, $.abstract_block_pointer_declarator],
    [$.explicit_object_parameter_declaration, $.expression],
    [$._lambda_capture_identifier, $.attribute],
    [$._class_name, $._method],
  ],

  rules: {},
}));
