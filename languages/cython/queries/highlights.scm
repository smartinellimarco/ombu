; inherits: python
; From Helix (MPL-2.0).

; Types
(int_type) @type.builtin

(c_type
  (identifier) @type)

(c_type
  type: (identifier) @namespace
  (identifier))

(maybe_typed_name
  type: (identifier) @type)

([
  (c_type
    .
    (identifier) @type.builtin)
  (maybe_typed_name
    type: (identifier) @type.builtin)
]
  (#any-of? @type.builtin "Py_UNICODE"
    "Py_hash_t" "Py_ssize_t" "Py_tss_t" "bint" "bool" "bytearray" "bytes" "char" "complex" "dict" "double"
    "float" "frozenset" "int" "list" "long" "memoryview" "object" "ptrdiff_t" "set" "short" "size_t"
    "slice" "ssize_t" "str" "tuple" "type" "unicode" "void"))

[
  (cppclass
    (c_identifier
      name: (identifier) @type))
  (enum
    (identifier) @type)
  (fused
    (identifier) @type)
  (struct
    (c_identifier
      name: (identifier) @type))
]

(ctypedef_statement
  (cvar_decl
    (identifier) @type))

(class_definition
  (c_type
    (identifier) @type))

(template_param
  (identifier) @type.parameter)

; Names
(maybe_typed_name
  name: (identifier) @variable)

(c_parameters
  (maybe_typed_name
    name: (identifier) @variable.parameter))

((c_parameters
  (maybe_typed_name
    name: (identifier) @variable.builtin))
  (#any-of? @variable.builtin "cls" "self"))

(typed_parameter
  (identifier) @variable.parameter)

(struct_suite
  (cvar_decl
    (identifier) @variable.other.member))

(class_definition
  body: (block
    (cdef_statement
      (cvar_def
        (maybe_typed_name
          name: (identifier) @variable.other.member)))))

(enum
  (enum_block
    (c_identifier
      name: (identifier) @type.enum.variant)))

(enum
  (c_identifier
    name: (identifier) @type.enum.variant))

(keyword_argument
  name: (identifier) @variable.parameter)

(DEF_statement
  name: (identifier) @constant)

((identifier) @constant.builtin
  (#eq? @constant.builtin "NULL"))

; Functions
(cvar_def
  (maybe_typed_name
    name: (identifier) @function)
  (c_function_definition))

(class_definition
  body: (block
    (cdef_statement
      (cvar_def
        (maybe_typed_name
          name: (identifier) @function.method)
        (c_function_definition)))))

(cvar_decl
  (identifier) @function
  (c_function_definition))

(cvar_decl
  (c_name
    (identifier) @function)
  (c_function_definition))

(operator_name) @function

(property_definition
  (identifier) @function.method)

; Keywords
[
  "cdef"
  "cpdef"
  "ctypedef"
] @keyword.storage.type

[
  "class"
  "cppclass"
  "enum"
  "fused"
  "packed"
  "property"
  "struct"
  "union"
] @keyword.storage.type

[
  (gil_spec)
  (storageclass)
  "extern"
  "nogil"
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

(for_from_loop
  "from" @keyword.control.repeat)

(for_in_loop
  "in" @keyword.control.repeat)

((exception_value) @keyword.control.exception
  (#match? @keyword.control.exception "^(except [+*]|except[+*]|noexcept)"))

(exception_value
  "except" @keyword.control.exception)

(typed_parameter
  "None" @constant.builtin)

; Signs
[
  (for_from_relation)
  (type_modifier)
] @operator

(cast_expression
  [
    "<"
    ">"
  ] @punctuation.bracket)

; # cython: boundscheck=False
((comment) @keyword.directive
  (#match? @keyword.directive "^#\\s*(cython|distutils)\\s*:"))
