; inherits: python
; From Helix (MPL-2.0).

; Types
(type
  (identifier) @type)

(type_parameter
  (type
    (constrained_type
      .
      (type
        (identifier) @type.parameter))))

((type
  (identifier) @type.builtin)
  (#any-of? @type.builtin "AnyType"
    "Bool" "Copyable" "DType" "Dict" "Float16" "Float32" "Float64" "Int" "Int16" "Int32" "Int64" "Int8"
    "List" "Movable" "NoneType" "Optional" "SIMD" "Self" "Set" "String" "StringLiteral" "Stringable"
    "Tuple" "UInt" "UInt16" "UInt32" "UInt64" "UInt8"))

(class_definition
  superclasses: (argument_list
    (identifier) @type))

; Keywords
"fn" @keyword.function

"struct" @keyword.storage.type

[
  "alias"
  "var"
] @keyword.storage.type

[
  "borrowed"
  "inout"
  "owned"
] @keyword.storage.modifier

"raises" @keyword.storage.modifier

(assignment
  left: (identifier) @constant
  .
  "="
  .
  (_)
  (#match? @constant "^[A-Z][A-Z0-9_]*$"))

; Parameters after borrowed, inout and owned
(typed_parameter
  (identifier) @variable.parameter)

((typed_parameter
  (identifier) @variable.builtin)
  (#eq? @variable.builtin "self"))

(function_definition
  name: (identifier) @constructor
  (#any-of? @constructor "__copyinit__" "__init__" "__moveinit__"))

((call
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin "abort"
    "bitcast" "constrained" "debug_assert" "isa" "len" "print" "range" "rebind" "simdwidthof" "sizeof"))
