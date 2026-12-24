(source_file
  (function_declaration
    name: (_) @name) @definition.function)

(source_file
  (function_definition
    name: (_) @name) @definition.function)

[
  (class
    name: (_) @name)
  (enum_struct
    name: (_) @name)
  (methodmap
    name: (_) @name)
  (struct
    name: (_) @name)
] @definition.class

[
  (enum
    name: (_) @name)
  (funcenum
    name: (_) @name)
  (functag
    name: (_) @name)
  (typedef
    name: (_) @name)
  (typeset
    name: (_) @name)
] @definition.type

(members
  (function_declaration
    name: (_) @name) @definition.method)

(members
  (function_definition
    name: (_) @name) @definition.method)

(members
  (function_declaration
    !type
    !tag
    name: (_) @name) @definition.constructor)

(members
  (function_definition
    !type
    !tag
    name: (_) @name) @definition.constructor)

(property
  name: (_) @name) @definition.property

(source_file
  (variable_declaration
    (variable
      name: (_) @name)) @definition.constant)

(preproc_define
  name: (_) @name) @definition.constant

(preproc_define
  name: (_) @name
  parameters: (_)) @definition.macro
