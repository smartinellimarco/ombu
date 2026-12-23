; From nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @constant
  (#match? @constant "^_*[A-Z][A-Z\\d_]+$"))

(member_access
  member: (identifier) @variable.other.member)

((member_access
  member: (identifier) @constant)
  (#match? @constant "^_*[A-Z][A-Z\\d_]+$"))

; Types
(type_identifier
  (identifier) @type)

(decl_class
  typename: (identifier) @type)

(superclass
  typename: (identifier) @type)

(decl_enum
  [
    superenum: (identifier) @type
    typename: (identifier) @type
  ])

(type_parameter
  name: (identifier) @type.parameter)

(typedef
  alias: (identifier) @type)

[
  "auto"
  (type_primitive)
] @type.builtin

; EWeapon.RIFLE, Math.Max(1, 2)
([
  (invokation
    instance: (identifier) @type)
  (member_access
    accessed: (identifier) @type)
] (#match? @type "^[A-Z]\\w*[a-z]"))

; Fields and variables
(decl_field
  name: (identifier) @variable.other.member)

([
  (decl_field
    (field_modifier) @_modifier
    name: (identifier) @constant)
  (decl_variable
    (variable_modifier) @_modifier
    name: (identifier) @constant)
] (#eq? @_modifier "const"))

(enum_member
  name: (identifier) @type.enum.variant)

(formal_parameter
  name: (identifier) @variable.parameter)

(actual_parameter
  name: (identifier) @variable.parameter)

; Functions
(decl_method
  name: (identifier) @function)

(class_body
  (decl_method
    name: (identifier) @function.method))

(invokation
  invoked: (identifier) @function)

(invokation
  instance: (_)
  invoked: (identifier) @function.method)

; The constructor and the destructor have the name of the class
((decl_class
  typename: (identifier) @_class
  body: (class_body
    (decl_method
      name: (identifier) @constructor)))
  (#eq? @constructor @_class))

(new
  type: (type_identifier
    (identifier) @constructor))

; [Attribute("1", UIWidgets.EditBox)]
(attribute_list
  [
    (identifier) @attribute
    (invokation
      invoked: (identifier) @attribute)
  ])

[
  (super)
  (this)
] @variable.builtin

; Keywords
[
  "class"
  "enum"
  "typedef"
] @keyword.storage.type

"extends" @keyword

[
  "autoptr"
  "ref"
  (class_modifier)
  (field_modifier)
  (formal_parameter_modifier)
  (method_modifier)
  (variable_modifier)
] @keyword.storage.modifier

[
  "delete"
  "new"
] @keyword.operator

"return" @keyword.control.return

[
  "case"
  "default"
  "else"
  "if"
  "switch"
] @keyword.control.conditional

[
  "break"
  "continue"
  "for"
  "foreach"
  "while"
] @keyword.control.repeat

(switch_body
  (_
    (break
      "break" @keyword.control.conditional)))

[
  (preproc_define)
  (preproc_else)
  (preproc_endif)
  (preproc_ifdef)
  (preproc_ifndef)
  (preproc_include)
] @keyword.directive

(preproc_const) @constant

(preproc_include
  (preproc_const) @string.special.path)

; Values
(literal_null) @constant.builtin

(literal_bool) @constant.builtin.boolean

(literal_int) @constant.numeric.integer

(literal_float) @constant.numeric.float

(literal_string) @string

(escape_sequence) @constant.character.escape

; Signs
[
  "!"
  "!="
  "%"
  "&"
  "&&"
  "&="
  "*"
  "*="
  "+"
  "++"
  "+="
  "-"
  "--"
  "-="
  "/"
  "/="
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
  "^"
  "^="
  "|"
  "|="
  "||"
  "~"
] @operator

[
  ","
  "."
  ":"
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
  (type_parameters
    [
      "<"
      ">"
    ] @punctuation.bracket)
  (types
    [
      "<"
      ">"
    ] @punctuation.bracket)
]

(comment_line) @comment.line

(comment_block) @comment.block

(doc_line) @comment.line.documentation

(doc_block) @comment.block.documentation
