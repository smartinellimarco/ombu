; inherits: python
; From Helix (MPL-2.0).

; Types
(type
  (identifier) @type)

((type
  (identifier) @type.builtin)
  (#any-of? @type.builtin "AnyType"
    "Bool" "Copyable" "DType" "Dict" "Float16" "Float32" "Float64" "Int" "Int16" "Int32" "Int64" "Int8"
    "List" "Movable" "NoneType" "Optional" "SIMD" "Self" "Set" "String" "StringLiteral" "Stringable"
    "Tuple" "UInt" "UInt16" "UInt32" "UInt64" "UInt8"))

(class_definition
  superclasses: (argument_list
    (identifier) @type))

(class_definition
  superclasses: (argument_list
    (conformance
      (identifier) @type)))

(comptime_definition
  name: (identifier) @constant)

((comptime_definition
  name: (identifier) @type)
  (#match? @type "^_*[A-Z][a-zA-Z0-9]*[a-z]"))

"__generator_type" @type.builtin

; Parameters
(parameters
  (typed_parameter
    (identifier) @variable.parameter))

(receiver
  (identifier) @variable.parameter)

(receiver
  (list_splat_pattern
    (identifier) @variable.parameter))

(typed_parameter
  [
    (dictionary_splat_pattern
      (identifier) @variable.parameter)
    (list_splat_pattern
      (identifier) @variable.parameter)
  ])

(type_parameter
  (keyword_argument
    name: (identifier) @variable.parameter))

((typed_parameter
  (identifier) @variable.builtin)
  (#eq? @variable.builtin "self"))

((receiver
  (identifier) @variable.builtin)
  (#eq? @variable.builtin "self"))

; What a definition takes when it is compiled
(comptime_parameters
  (identifier) @type.parameter)

(comptime_parameters
  (typed_parameter
    (identifier) @type.parameter))

(comptime_parameters
  (typed_parameter
    (list_splat_pattern
      (identifier) @type.parameter)))

(comptime_parameters
  (typed_default_parameter
    name: (identifier) @type.parameter))

; Keywords
[
  "def"
  "fn"
] @keyword.function

[
  "alias"
  "comptime"
  "enum"
  "extension"
  "struct"
  "trait"
  "union"
  "var"
] @keyword.storage.type

(assignment
  "ref" @keyword.storage.modifier)

(for_statement
  [
    "mut"
    "ref"
  ] @keyword.storage.modifier)

(reference_type
  "ref" @keyword.storage.modifier)

(convention
  [
    "borrowed"
    "deinit"
    "imm"
    "inout"
    "mut"
    "out"
    "owned"
    "read"
    "ref"
    "var"
  ] @keyword.storage.modifier)

(effect
  [
    "abi"
    "capturing"
    "escaping"
    "raises"
    "register_passable"
    "thin"
    "unified"
  ] @keyword.storage.modifier)

"guard" @keyword.control.conditional

(binding_pattern
  "ref" @keyword.storage.modifier)

[
  "__accesses"
  "none"
  "where"
] @keyword

(accesses
  [
    "imm"
    "mut"
    "read"
  ] @keyword.storage.modifier)

(function_definition
  name: (identifier) @constructor
  (#any-of? @constructor "__copyinit__" "__init__" "__moveinit__"))

((call
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin "abort"
    "bitcast" "constrained" "debug_assert" "isa" "len" "print" "range" "rebind" "simdwidthof" "sizeof"))

(implicit_member
  attribute: (identifier) @type.enum.variant)

(member_pattern
  (identifier) @type.enum.variant)

(case_definition
  name: (identifier) @type.enum.variant)

; `x^` gives x away
(transfer
  "^" @operator)

(comptime_separator) @operator
