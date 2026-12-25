; inherits: python
(cdef_statement
  (c_function_definition
    declarator: [
      (function_declarator
        declarator: (identifier) @name)
      (pointer_declarator
        (function_declarator
          declarator: (identifier) @name))
      (pointer_declarator
        (pointer_declarator
          (function_declarator
            declarator: (identifier) @name)))
    ])) @definition.function

(struct_definition
  name: (identifier) @name) @definition.struct

(enum_definition
  name: (identifier) @name) @definition.enum

(cppclass_definition
  name: (identifier) @name) @definition.class

(fused_definition
  name: (identifier) @name) @definition.type

(ctypedef_statement
  (c_declaration
    declarator: [
      (identifier) @name
      (array_declarator
        declarator: (identifier) @name)
      (function_declarator
        (parenthesized_declarator
          (pointer_declarator
            declarator: (identifier) @name)))
      (pointer_declarator
        declarator: (identifier) @name)
    ])) @definition.type

(DEF_statement
  name: (identifier) @name) @definition.constant

(class_definition
  name: (dotted_name
    (identifier) @name .)) @definition.class
