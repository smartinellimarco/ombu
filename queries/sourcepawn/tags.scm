(function_definition
  name: (identifier) @name) @definition.function

(function_declaration
  name: (identifier) @name) @definition.function

(methodmap
  name: (identifier) @name) @definition.class

(enum_struct
  name: (identifier) @name) @definition.class

(struct
  name: (identifier) @name) @definition.class

(enum
  name: (identifier) @name) @definition.type

(typedef
  name: (identifier) @name) @definition.type

(typeset
  name: (identifier) @name) @definition.type

(functag
  name: (identifier) @name) @definition.type

(funcenum
  name: (identifier) @name) @definition.type

[
  (enum_struct_method
    name: (identifier) @name)
  (methodmap_method
    name: (identifier) @name)
  (methodmap_native
    name: (identifier) @name)
] @definition.method

[
  (methodmap_method_constructor
    name: (identifier) @name)
  (methodmap_native_constructor
    name: (identifier) @name)
] @definition.constructor

(methodmap_property
  name: (identifier) @name) @definition.property

(global_variable_declaration
  (variable_declaration
    name: (identifier) @name)) @definition.constant

(preproc_macro
  name: (identifier) @name) @definition.macro

(preproc_define
  name: (identifier) @name) @definition.constant
