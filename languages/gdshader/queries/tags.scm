(function_definition
  declarator: (identifier) @name) @definition.function

(struct_definition
  name: (identifier) @name) @definition.struct

(source_file
  (const_declaration
    (init_declarator
      declarator: [
        (array_declarator
          declarator: (identifier) @name)
        (identifier) @name
      ])) @definition.constant)

(uniform_declaration
  [
    (array_declarator
      declarator: (identifier) @name)
    (identifier) @name
  ]) @definition.variable

(varying_declaration
  [
    (array_declarator
      declarator: (identifier) @name)
    (identifier) @name
  ]) @definition.variable

(preproc_define
  name: (identifier) @name) @definition.macro

(preproc_define_func
  name: (identifier) @name) @definition.macro
