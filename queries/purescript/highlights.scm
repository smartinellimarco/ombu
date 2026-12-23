; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(variable) @variable

; Modules and types
(module) @namespace

(type) @type

((type) @type.builtin
  (#any-of? @type.builtin "Array"
    "Boolean" "Char" "Effect" "Either" "Int" "Maybe" "Number" "Ordering" "Record" "String" "Tuple" "Unit"
    "Void"))

(type_variable) @type.parameter

(constructor) @type.enum.variant

[
  (type_role)
  (type_wildcard)
] @type.builtin

; Members and parameters
[
  (field_name)
  (field_pun)
] @variable.other.member

(record_accessor
  field: (variable) @variable.other.member)

(exp_record_access
  field: (variable) @variable.other.member)

(patterns
  (pat_name
    (variable) @variable.parameter))

[
  (pat_wildcard)
  (wildcard)
] @variable.builtin

(hole) @label

; Functions
(function
  name: (variable) @function
  patterns: (_))

(function
  name: (variable) @function
  rhs: (exp_lambda))

(signature
  name: (variable) @function)

(foreign_import
  name: (variable) @function)

(instance_name) @function

(var_import
  (variable) @function)

(export
  (variable) @function)

(exp_apply
  .
  (exp_name
    [
      (variable) @function
      (qualified_variable
        (variable) @function)
    ]))

(exp_ticked
  (exp_name
    [
      (variable) @function
      (qualified_variable
        (variable) @function)
    ]))

(exp_infix
  .
  (exp_name
    [
      (variable) @function
      (qualified_variable
        (variable) @function)
    ])
  .
  (operator) @_operator
  (#any-of? @_operator "$" "<$>" ">>=" "=<<" "<<<" ">>>" "<*>" ">=>" "<=<"))

(exp_infix
  (operator) @_operator
  .
  (exp_name
    [
      (variable) @function
      (qualified_variable
        (variable) @function)
    ])
  (#any-of? @_operator "<<<" ">>>" ">=>" "<=<" "#"))

; Literals
[
  (string)
  (triple_quote_string)
] @string

(char) @constant.character

(integer) @constant.numeric.integer

(number) @constant.numeric.float

((variable) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "false" "true"))

((variable) @constant.builtin
  (#eq? @constant.builtin "unit"))

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^[{]-"))

((comment) @comment.line.documentation
  (#match? @comment.line.documentation "^-- [|]"))

; Keywords
[
  "ado"
  "as"
  "derive"
  "do"
  "forall"
  "foreign"
  "hiding"
  "in"
  "infix"
  "infixl"
  "infixr"
  "let"
  "∀"
  (where)
] @keyword

[
  "class"
  "data"
  "instance"
  "module"
  "newtype"
  "type"
] @keyword.storage.type

(class_instance
  "else" @keyword)

(type_role_declaration
  "role" @keyword)

[
  "case"
  "else"
  "if"
  "of"
  "then"
] @keyword.control.conditional

"import" @keyword.control.import

(foreign_import
  "import" @keyword)

; Signs
[
  "-"
  "->"
  "::"
  "<-"
  "<="
  "="
  "=>"
  "@"
  "\\"
  "`"
  "|"
  "←"
  "→"
  "⇐"
  "⇒"
  "∷"
  (all_names)
  (operator)
  (type_operator)
] @operator

[
  "."
  ":"
  ";"
  (comma)
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
