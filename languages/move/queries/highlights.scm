; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (identifier)
  (variable_identifier)
] @variable

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]*$"))

; An error is a constant: ENotOwner
((identifier) @constant
  (#match? @constant "^E[A-Z]"))

([
  (identifier)
  (variable_identifier)
] @variable.builtin
  (#any-of? @variable.builtin "_" "self"))

[
  (function_parameter
    name: (variable_identifier) @variable.parameter)
  (lambda_bindings
    (bind_var
      (variable_identifier) @variable.parameter))
]

((function_parameter
  name: (variable_identifier) @variable.builtin)
  (#eq? @variable.builtin "self"))

(constant_identifier) @constant

(field_identifier) @variable.other.member

(dot_expression
  access: (name_expression
    (module_access
      member: (identifier) @variable.other.member)))

; Functions
(function_identifier) @function

(call_expression
  access: (module_access
    member: (identifier) @function))

(dot_expression
  access: (call_expression
    access: (module_access
      member: (identifier) @function.method)))

(macro_call_expression
  access: (macro_module_access
    access: (module_access
      member: (identifier) @function.macro)
    "!" @function.macro))

; Types
(module_identifier) @namespace

[
  (enum_identifier)
  (struct_identifier)
] @type

(type_parameter_identifier) @type.parameter

(primitive_type) @type.builtin

(ability) @type.builtin

(apply_type
  (module_access
    member: (identifier) @type))

((apply_type
  (module_access
    member: (identifier) @type.builtin))
  (#eq? @type.builtin "vector"))

(bind_unpack
  (module_access
    member: (identifier) @type))

(pack_expression
  access: (module_access
    member: (identifier) @constructor))

(use_member
  member: (identifier) @function)

((use_member
  (identifier) @type)
  (#match? @type "^[A-Z]"))

((use_member
  member: (identifier) @namespace)
  (#eq? @namespace "Self"))

((use_member
  member: (identifier) @_self
  alias: (identifier) @namespace)
  (#eq? @_self "Self"))

(variant_identifier) @type.enum.variant

((module_access
  module: (module_identifier) @type
  member: (identifier) @type.enum.variant)
  (#match? @type "^[A-Z]"))

[
  "vector<"
  "vector["
] @type.builtin

; Literals
(bool_literal) @constant.builtin.boolean

(num_literal) @constant.numeric.integer

(address_literal) @constant

[
  (byte_string_literal)
  (hex_string_literal)
] @string

[
  (label)
  (block_identifier)
] @label

(label
  (identifier) @label)

(line_comment) @comment.line

((line_comment) @comment.line.documentation
  (#match? @comment.line.documentation "^///([^/]|$)"))

(block_comment) @comment.block

((block_comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/[*][*][^*/]"))

(annotation_item
  name: (identifier) @attribute)

(annotation_item
  value: (identifier) @constant)

; Keywords
[
  "const"
  "enum"
  "let"
  "module"
  "struct"
] @keyword.storage.type

[
  "entry"
  "inline"
  "macro"
  "mut"
  "native"
  "phantom"
  "public"
  (visibility_modifier)
  "&mut"
] @keyword.storage.modifier

"fun" @keyword.function

[
  "else"
  "if"
  "match"
] @keyword.control.conditional

[
  "break"
  "continue"
  "for"
  "loop"
  "while"
] @keyword.control.repeat

(for_expression
  "in" @keyword.control.repeat)

[
  "abort"
  "return"
] @keyword.control.return

"use" @keyword.control.import

[
  "as"
  "choose"
  "copy"
  "is"
  "move"
] @keyword.operator

(quantifier_expression
  [
    "exists"
    "forall"
  ] @keyword.operator)

(use_member
  "as" @keyword.control.import)

(use_module
  "as" @keyword.control.import)

[
  "acquires"
  "address"
  "friend"
  "has"
  "pure"
  "reads"
  "script"
  "spec"
  "writes"
] @keyword

(primitive_type
  "address" @type.builtin)

; What only a spec says
[
  (condition_kind)
  (invariant_modifier)
  "apply"
  "assert"
  "assume"
  "decreases"
  "ensures"
  "except"
  "global"
  "include"
  "internal"
  "induct"
  "lemma"
  "local"
  "post"
  "pragma"
  "proof"
  "schema"
  "split"
  "succeeds_if"
  "to"
  "unfold"
  "update"
  "where"
  "with"
  "witness"
] @keyword

(quantifier_binding
  "in" @keyword.operator)

; Signs
[
  (binary_operator)
  (unary_op)
  "!"
  "%="
  "&"
  "&="
  "*"
  "*="
  "+"
  "+="
  "-="
  "->"
  ".."
  "/="
  "<<="
  "="
  "=>"
  ">>="
  "^="
  "|="
] @operator

[
  ","
  "."
  ":"
  "::"
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  (lambda_bindings
    "|" @punctuation.bracket)
  (type_arguments
    ">" @punctuation.bracket)
  (type_arguments
    "<" @punctuation.bracket)
  (type_parameters
    [
      "<"
      ">"
    ] @punctuation.bracket)
]

(annotation
  "#[" @punctuation.special
  "]" @punctuation.special)

(module_access
  "$" @punctuation.special)

(function_parameter
  "$" @punctuation.special)
