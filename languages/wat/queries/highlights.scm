; Names, by what is named
(identifier) @variable

[
  (function
    name: (identifier) @function)
  (start
    (identifier) @function)
  (elements
    "func"
    (identifier) @function)
]

((reference
  .
  "("
  .
  "func"
  (identifier) @function))

[
  (type_definition
    name: (identifier) @type)
  (subtype
    (identifier) @type)
  (reference_type
    (identifier) @type)
  (exact_type
    (identifier) @type)
  (continuation_type
    (identifier) @type)
]

(reference
  .
  "("
  .
  "type"
  (identifier) @type)

[
  (component
    (identifier) @namespace)
  (instance
    name: (identifier) @namespace)
  (instantiation
    (identifier) @namespace)
  (module
    (identifier) @namespace)
]

; (func $a), and the one that is in $a in (func $a "b")
((reference
  [
    "component"
    "instance"
    "module"
  ]
  (identifier) @namespace))

((declaration
  [
    "component"
    "instance"
    "module"
  ]
  name: (identifier) @namespace))

(reference
  (identifier) @namespace
  .
  (string))

(alias
  (identifier) @namespace)

((declaration
  "func"
  name: (identifier) @function))

((declaration
  "type"
  name: (identifier) @type))

[
  (composite_type
    (identifier) @type)
  (parameters
    !name
    (identifier) @type)
  (results
    (identifier) @type)
  (type_bound
    (identifier) @type)
  (type_member
    (identifier) @type)
  (canon
    (identifier) @type)
]

(command
  (identifier) @namespace)

(parameters
  name: (identifier) @variable.parameter)

(struct_field
  name: (identifier) @variable.other.member)

[
  (block
    (identifier) @label)
  (loop
    (identifier) @label)
  (if
    (identifier) @label)
  (try
    (identifier) @label)
  (handler
    (identifier) @label)
]

; What an instruction names says what it is
((opcode) @_op
  .
  (identifier) @function
  (#any-of? @_op "call" "ref.func" "return_call"))

((opcode) @_op
  .
  (identifier) @type
  (#match? @_op "^(call_ref|return_call_ref|struct[.].*|array[.].*|cont[.].*|resume.*|switch)$"))

((opcode) @_op
  .
  (identifier) @type
  .
  (identifier) @variable.other.member
  (#match? @_op "^struct[.]"))

((opcode) @_op
  (identifier) @label
  (#match? @_op "^br"))

; Types
[
  (heap_type)
  (number_type)
  (shape)
] @type.builtin

((reference_type) @type.builtin
  (#match? @type.builtin "^[a-z]"))

(reference_type
  "ref" @type.builtin)

[
  "array"
  "cont"
  "struct"
] @type.builtin

(primitive_type) @type.builtin

(resource_type
  "resource" @type.builtin)

(type_bound
  "resource" @type.builtin)

; Instructions
(opcode) @keyword.operator

; What a module has
[
  "alias"
  "binary"
  "canon"
  "case"
  "component"
  "core"
  "data"
  "declare"
  "definition"
  "elem"
  "eq"
  "field"
  "global"
  "instance"
  "instantiate"
  "item"
  "local"
  "memory"
  "module"
  "offset"
  "pagesize"
  "quote"
  "rec"
  "start"
  "sub"
  "table"
  "tag"
  "type"
  "value"
  "with"
] @keyword.storage.type

(type_member
  "error" @keyword.storage.type)

[
  "dtor"
  "rep"
] @keyword

[
  "func"
  "param"
  "result"
] @keyword.function

(heap_type
  "func" @type.builtin)

(composite_type
  [
    "borrow"
    "enum"
    "flags"
    "future"
    "list"
    "map"
    "option"
    "own"
    "record"
    "result"
    "stream"
    "tuple"
    "variant"
  ] @type.builtin)

(composite_value
  [
    "binary"
    "entry"
    "enum"
    "flags"
    "list"
    "map"
    "record"
    "some"
    "tuple"
    "variant"
  ] @type.builtin)

[
  "async"
  "cancellable"
  "exact"
  "final"
  "gc"
  "mut"
  "null"
  "shared"
] @keyword.storage.modifier

[
  "export"
  "import"
  "outer"
] @keyword.control.import

; Between a component and its modules
(builtin) @function.builtin

[
  "callback"
  "core-type"
  "external-id"
  "implements"
  "interface"
  "post-return"
  "realloc"
  "string-encoding"
  "version-suffix"
] @variable.parameter

(encoding) @constant

[
  "block"
  "end"
] @keyword.control

[
  "else"
  "if"
  "then"
] @keyword.control.conditional

(if
  "end" @keyword.control.conditional)

"loop" @keyword.control.repeat

(loop
  "end" @keyword.control.repeat)

[
  "catch"
  "catch_all"
  "catch_all_ref"
  "catch_ref"
  "delegate"
  "do"
  "on"
  "switch"
  "try"
  "try_table"
] @keyword.control.exception

(try
  "end" @keyword.control.exception)

(memory_argument
  [
    "align"
    "offset"
  ] @variable.parameter)

; Scripts
[
  "assert_exception"
  "assert_exhaustion"
  "assert_invalid"
  "assert_invalid_custom"
  "assert_malformed"
  "assert_malformed_custom"
  "assert_return"
  "assert_return_arithmetic_nan"
  "assert_return_canonical_nan"
  "assert_suspension"
  "assert_trap"
  "assert_unlinkable"
] @function.builtin

[
  "either"
  "get"
  "input"
  "invoke"
  "output"
  "register"
  "script"
  "thread"
  "wait"
] @keyword

; Literals
(string) @string

(escape_sequence) @constant.character.escape

(boolean) @constant.builtin.boolean

(value
  [
    "error"
    "none"
    "ok"
  ] @constant.builtin)

(composite_value
  [
    "error"
    "none"
    "ok"
  ] @constant.builtin)

(integer) @constant.numeric.integer

(float) @constant.numeric.float

"=" @operator

[
  "("
  ")"
] @punctuation.bracket

; (@name "x")
(annotation) @attribute

(annotation
  "(@" @punctuation.bracket)

(annotation
  (string) @string)

(comment_line) @comment.line

(comment_block) @comment.block
