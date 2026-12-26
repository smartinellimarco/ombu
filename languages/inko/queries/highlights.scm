; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

(constant) @constant

; Types
(type) @type

(generic_type
  name: _ @type)

(class
  name: _ @type)

(trait
  name: _ @type)

(implement_trait
  class: _ @type)

(reopen_class
  name: _ @type)

(bound
  name: _ @type.parameter)

(type_parameter
  name: _ @type.parameter)

(symbols
  (constant) @type)

(import_as
  (constant) @type)

(call
  receiver: (constant) @type)

((type) @type.builtin
  (#any-of? @type.builtin "Bool"
    "Float" "Float32" "Float64" "Int" "Int16" "Int32" "Int64" "Int8" "Never" "Nil" "Pointer" "Self"
    "String" "UInt16" "UInt32" "UInt64" "UInt8"))

((generic_type
  name: (constant) @type.builtin)
  (#eq? @type.builtin "Pointer"))

(define_case
  name: _ @type.enum.variant)

(enum_pattern
  name: (constant) @type.enum.variant)

(enum_pattern
  name: (scoped_type
    name: (type) @type.enum.variant))

(constant_pattern
  name: (constant) @type.enum.variant)

((constant) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

; Members and parameters
(field) @variable.other.member

(assign_receiver_field
  name: (name) @variable.other.member)

(replace_receiver_field
  name: (name) @variable.other.member)

(argument
  name: _ @variable.parameter)

(named_argument
  name: _ @variable.parameter)

; Functions
(method
  name: _ @function)

(class_body
  (method
    name: _ @function.method))

(trait_body
  (method
    name: _ @function.method))

(implement_trait_body
  (method
    name: _ @function.method))

(reopen_class_body
  (method
    name: _ @function.method))

(external_function
  name: _ @function)

(call
  name: _ @function)

(call
  receiver: (_)
  name: (name) @function.method)

((call
  name: (name) @constructor)
  (#match? @constructor "^[A-Z]"))

((call
  !receiver
  name: (name) @function.builtin)
  (#eq? @function.builtin "panic"))

; Modules
(path
  (identifier) @namespace)

(scoped_type
  module: (identifier) @namespace)

(modifier
  (identifier) @attribute)

(tags
  (identifier) @constant)

; Literals
(string) @string

(string_pattern) @string

(extern_import
  path: _ @string)

(escape_sequence) @constant.character.escape

(interpolation
  [
    "${"
    "}"
  ] @punctuation.special)

[
  (integer)
  (integer_pattern)
] @constant.numeric.integer

(float) @constant.numeric.float

[
  (boolean_pattern)
  (false)
  (true)
] @constant.builtin.boolean

(nil) @constant.builtin

(self) @variable.builtin

(wildcard_pattern) @variable.builtin

(line_comment) @comment.line

; Keywords
[
  "for"
  "impl"
] @keyword

"fn" @keyword.function

[
  "let"
  "trait"
  "type"
] @keyword.storage.type

[
  "extern"
  "inline"
  "mut"
  "noinline"
  "ref"
  "uni"
  (copy)
  (modifier)
  (mutable)
  (visibility)
] @keyword.storage.modifier

[
  "and"
  "as"
  "or"
] @keyword.operator

(ref
  "ref" @keyword.operator)

(mut
  "mut" @keyword.operator)

[
  "async"
  "await"
  "move"
  "recover"
] @keyword.control

[
  "case"
  "else"
  "if"
  "match"
] @keyword.control.conditional

(define_case
  "case" @keyword.storage.type)

[
  "loop"
  "while"
  (break)
  (next)
] @keyword.control.repeat

(for
  "for" @keyword.control.repeat)

(for
  "in" @keyword.control.repeat)

"return" @keyword.control.return

[
  "throw"
  "try"
] @keyword.control.exception

"import" @keyword.control.import

(import_as
  "as" @keyword.control.import)

; Signs
[
  "!="
  "%"
  "%="
  "&"
  "&="
  "*"
  "**"
  "**="
  "*="
  "+"
  "+="
  "-"
  "-="
  "->"
  "/"
  "/="
  ":="
  "<"
  "<<"
  "<<="
  "<="
  "="
  "=="
  ">"
  ">="
  ">>"
  ">>="
  ">>>"
  ">>>="
  "^"
  "^="
  "|"
  "|="
] @operator

[
  ","
  "."
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(not
  "!" @operator)

(rest_argument) @operator

(interpolation
  "}" @punctuation.special)
