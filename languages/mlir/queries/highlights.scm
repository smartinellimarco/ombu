(value) @variable

(result_number) @punctuation.special

; What an operation is made of: `scf.for %i = %a to %b step %c`
(operation
  (identifier) @keyword)

(operation
  (identifier) @keyword.storage.modifier
  (#any-of? @keyword.storage.modifier "nested" "private" "public"))

(operation
  (identifier) @keyword.control
  (#any-of? @keyword.control "case" "default" "do" "else" "then"))

; The dimensions of a map: `affine_map<(d0)[s0] -> (d0 + s0)>`
(group
  (identifier) @variable.parameter)

(list
  (identifier) @variable.parameter)

(angle_group
  (identifier) @constant.builtin)

(attribute_entry
  value: (identifier) @constant.builtin)

[
  (dictionary
    (identifier) @attribute)
  (metadata
    (identifier) @attribute)
]

(attribute_entry
  name: _ @attribute)

(attribute_name) @attribute

(alias_definition
  name: (attribute_name) @attribute)

; Types
(type_name) @type

((identifier) @type.builtin
  (#match? @type.builtin "^([su]?i[0-9]+|b?f[0-9]+\\w*|tf32|index|none)$"))

; `fastmath<fast>`
(parameterized
  name: (identifier) @keyword)

(parameterized
  name: (identifier) @type.builtin
  (#any-of? @type.builtin "complex" "memref" "tensor" "tuple" "vector"))

(parameterized
  name: (identifier) @function.builtin
  (#any-of? @function.builtin
    "affine_map" "affine_set" "array" "dense" "dense_resource" "distinct" "loc" "opaque" "sparse" "strided"))

; `!llvm.struct<(ptr, array<2 x i32>)>`
((identifier) @type.builtin
  (#any-of? @type.builtin
    "array" "func" "image" "matrix" "opaque" "ptr" "rtarray" "sampled_image" "sampler" "struct" "vec" "void")
  (#has-ancestor? @type.builtin type))

; Operations
(operation
  name: (operation_name) @function.builtin)

((operation_name) @keyword
  (#match? @keyword "^(\\w+\\.)*(func|global|module)$"))

((operation_name) @keyword.control
  (#match? @keyword.control "^(cf|scf|affine)\\."))

((operation_name) @keyword.control.return
  (#match? @keyword.control.return "(^|[._])(return|terminator|yield)$"))

; Names
(symbol_name) @function

(symbol
  (symbol_name) @namespace
  .
  "::")

(operation
  name: (operation_name) @_name
  (symbol
    (symbol_name) @namespace)
  (#match? @_name "module$"))

(operation
  name: (operation_name) @_name
  (symbol
    (symbol_name) @constant)
  (#match? @_name "global$"))

(block_name) @label

(operation
  name: (operation_name) @_name
  (group
    (value) @variable.parameter)
  (#match? @_name "func$"))

(block
  arguments: (group
    (value) @variable.parameter))

; Literals
[
  (dimensions)
  (number)
] @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "^[0-9]+(\\.|[eE])"))

((identifier) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "false" "true"))

((identifier) @constant.builtin
  (#any-of? @constant.builtin "unit" "unknown"))

(string) @string

; "test.op"(%a) : (i32) -> i32
(operation
  name: (string) @function.builtin)

(escape_sequence) @constant.character.escape

[
  "="
  "->"
  (operator)
] @operator

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  "{-#"
  "#-}"
] @punctuation.bracket

(angle_group
  [
    "<"
    ">"
  ] @punctuation.bracket)

[
  ","
  ":"
  "::"
] @punctuation.delimiter

(comment) @comment.line
