(function_definition
  name: (_) @name) @definition.function

(native_function_definition
  name: (_) @name) @definition.function

(macro_function_definition
  name: (_) @name) @definition.macro

(struct_definition
  name: (_) @name) @definition.struct

(enum_definition
  name: (_) @name) @definition.enum

(constant
  name: (_) @name) @definition.constant

(module_definition
  module_identity: (module_identity
    module: (_) @name)) @definition.module
