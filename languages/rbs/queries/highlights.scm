; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

; Types

(class_name
  (constant) @type)

(module_name
  (constant) @type)

(interface_name
  (interface) @type)

(alias_name
  (identifier) @type)

; The `::` is no node
(namespace) @punctuation.delimiter

(namespace
  (constant) @namespace)

[
  (simple_type_name)
  (type_name)
] @type

(type_variable) @type.parameter

[
  (builtin_type)
  (unnamed_parameter)
] @type.builtin

(self) @variable.builtin

(const_name
  (constant) @constant)

(global_name) @variable

; Members and parameters

[
  (cvar_name)
  (ivar_name)
] @variable.other.member

(method_name) @function.method

(attribute_member
  name: (method_name) @variable.other.member)

(keyword) @variable.parameter

(parameter
  (var_name) @variable.parameter)

(inline_doc
  (var_name) @variable.parameter)

; Literals

[
  (record_key)
  (symbol_literal)
] @string.special.symbol

(string_literal) @string

(escape_sequence) @constant.character.escape

(integer_literal) @constant.numeric.integer

[
  "false"
  "true"
] @constant.builtin.boolean

; Keywords

[
  "alias"
  "extend"
  "include"
  "prepend"
  "singleton"
  (attribyte_type)
  (inline_class_annotation)
  (inline_generic)
  (inline_override)
  (inline_skip)
] @keyword

[
  "class"
  "end"
  "interface"
  "module"
  "type"
] @keyword.storage.type

(builtin_type
  "class" @type.builtin)

"def" @keyword.function

[
  (generics_unchecked)
  (generics_variance)
  (visibility)
] @keyword.storage.modifier

[
  "as"
  "use"
] @keyword.control.import

; Signs

[
  "&"
  "*"
  "**"
  "->"
  "..."
  "<"
  "="
  "?"
  "^"
  "|"
  (block_operator)
  (optional_block_operator)
  (rest_operator)
] @operator

[
  ","
  "."
  ":"
  "?."
] @punctuation.delimiter

[
  "("
  "()"
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(annotation) @attribute

(annotation
  _ @attribute)

; What is a sign in a name

(method_name
  (operator
    _ @function.method))

(method_name
  [
    (constant_setter
      "=" @function.method)
    (constant_suffix
      "?" @function.method)
    (identifier_suffix
      "?" @function.method)
    (setter
      "=" @function.method)
  ])

; Comments of Ruby

(inline_prefix) @comment.line

(inline_doc_comment) @comment.line.documentation
