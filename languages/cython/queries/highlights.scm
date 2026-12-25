; inherits: python
; Types
(int_type) @type.builtin

(c_type
  (identifier) @type)

(c_type
  (identifier) @namespace
  .
  ".")

(c_type
  "complex" @type.builtin)

((c_type
  .
  (identifier) @type.builtin)
  (#any-of? @type.builtin "Py_UCS4" "Py_UNICODE"
    "Py_hash_t" "Py_ssize_t" "Py_tss_t" "bint" "bool" "bytearray" "bytes" "complex" "dict"
    "float" "frozenset" "list" "memoryview" "object" "ptrdiff_t" "set" "size_t"
    "slice" "ssize_t" "str" "tuple" "type" "unicode" "void"))

[
  (cppclass_definition
    name: (identifier) @type)
  (enum_definition
    name: (identifier) @type)
  (fused_definition
    name: (identifier) @type)
  (struct_definition
    name: (identifier) @type)
  (class_definition
    name: (dotted_name
      (identifier) @type .))
  (class_definition
    alias: (identifier) @type)
  (object_specification
    (identifier) @type)
]

(class_definition
  name: (dotted_name
    (identifier) @namespace
    .
    "."))

(template_parameter
  name: (identifier) @type.parameter)

; Names
([
  (aliased_declarator
    (identifier) @variable.other.member)
  (array_declarator
    declarator: (identifier) @variable.other.member)
  (c_declaration
    declarator: (identifier) @variable.other.member)
  (init_declarator
    declarator: (identifier) @variable.other.member)
  (pointer_declarator
    declarator: (identifier) @variable.other.member)
]
  (#has-ancestor? @variable.other.member "class_definition" "cppclass_definition" "struct_definition")
  (#not-has-ancestor? @variable.other.member "c_function_definition" "function_definition"))

(ctypedef_statement
  (c_declaration
    declarator: [
      (identifier) @type
      (array_declarator
        declarator: (identifier) @type)
      (function_declarator
        (parenthesized_declarator
          (pointer_declarator
            declarator: (identifier) @type)))
      (pointer_declarator
        declarator: (identifier) @type)
    ]))

([
  (array_declarator
    declarator: (identifier) @variable.parameter)
  (pointer_declarator
    declarator: (identifier) @variable.parameter)
]
  (#has-ancestor? @variable.parameter "c_parameters" "parameters"))

(c_parameter
  declarator: (identifier) @variable.parameter)

(c_typed_parameter
  declarator: (identifier) @variable.parameter)

(c_parameter
  .
  (identifier) @variable.parameter)

; What is declared for C has no use for the names
((c_parameter
  .
  (identifier) @type)
  (#has-ancestor? @type "extern_block"))

((c_parameter
  .
  (identifier) @type.builtin)
  (#any-of? @type.builtin "bint" "bytes" "char" "dict" "double" "float" "int" "list" "object" "size_t" "str" "tuple"))

((c_parameter
  .
  (identifier) @variable.builtin)
  (#any-of? @variable.builtin "cls" "self"))

(enumerator
  name: (identifier) @type.enum.variant)

(DEF_statement
  name: (identifier) @constant)

((identifier) @constant.builtin
  (#eq? @constant.builtin "NULL"))

; Functions
(function_declarator
  declarator: (identifier) @function)

(function_declarator
  declarator: (aliased_declarator
    (identifier) @function))

((function_declarator
  declarator: (identifier) @function.method)
  (#has-ancestor? @function.method "class_definition" "cppclass_definition"))

(operator_name) @function

(property_definition
  name: (identifier) @function.method)

; Keywords
[
  "cdef"
  "check_size"
  "cpdef"
  "cppclass"
  "ctypedef"
  "enum"
  "fused"
  "object"
  "property"
  "struct"
  "union"
] @keyword.storage.type

[
  (gil_spec)
  (storageclass)
  (type_qualifier)
  "const"
  "extern"
  "namespace"
] @keyword.storage.modifier

[
  "cimport"
  "include"
] @keyword.control.import

(extern_block
  "from" @keyword.control.import)

[
  "DEF"
  "ELIF"
  "ELSE"
  "IF"
] @keyword.directive

[
  "new"
  "sizeof"
] @keyword.operator

(gil_spec
  "with" @keyword.storage.modifier)

((with_item
  (identifier) @keyword.storage.modifier)
  (#any-of? @keyword.storage.modifier "gil" "nogil"))

(for_statement
  "from" @keyword.control.repeat)

(range
  "by" @keyword.control.repeat)

; Signs
[
  "&&"
  "?"
] @operator

(cast_expression
  [
    "<"
    ">"
  ] @punctuation.bracket)

(exception_value
  [
    "*"
    "+"
    "?"
    "except"
    "noexcept"
  ] @keyword.control.exception)

(exception_value
  (dotted_name
    (identifier) @type))

[
  (variadic_parameter)
  (wildcard_import)
] @operator

; # cython: boundscheck=False
((comment) @keyword.directive
  (#match? @keyword.directive "^#\\s*(cython|distutils)\\s*:"))
