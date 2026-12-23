; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; A name alone is a constant
((name) @constant
  (#not-has-parent? @constant "variable_name"))

((name) @constant.builtin
  (#match? @constant.builtin "^__[A-Z]+__$"))

(variable_name) @variable

((variable_name) @variable.builtin
  (#any-of? @variable.builtin
    "$GLOBALS" "$_COOKIE" "$_ENV" "$_FILES" "$_GET" "$_POST" "$_REQUEST" "$_SERVER" "$_SESSION" "$this"))

(relative_scope) @variable.builtin

; Namespaces and imports

(namespace_name
  (name) @namespace)

(relative_name
  "namespace" @namespace)

(namespace_use_clause
  [
    (name) @type
    (qualified_name
      (name) @type)
  ])

(namespace_use_clause
  alias: (name) @type)

(namespace_use_clause
  type: "function"
  [
    (name) @function
    (qualified_name
      (name) @function)
  ])

(namespace_use_clause
  type: "const"
  [
    (name) @constant
    (qualified_name
      (name) @constant)
  ])

(namespace_use_declaration
  type: "function"
  body: (namespace_use_group
    (namespace_use_clause
      [
        (name) @function
        (qualified_name
          (name) @function)
      ])))

(namespace_use_declaration
  type: "const"
  body: (namespace_use_group
    (namespace_use_clause
      [
        (name) @constant
        (qualified_name
          (name) @constant)
      ])))

; Types

[
  (bottom_type)
  (cast_type)
  (primitive_type)
] @type.builtin

(named_type
  [
    (name) @type
    (qualified_name
      (name) @type)
    (relative_name
      (name) @type)
  ])

((named_type
  (name) @type.builtin)
  (#any-of? @type.builtin "parent" "self" "static"))

(class_declaration
  name: (name) @type)

(enum_declaration
  name: (name) @type)

(interface_declaration
  name: (name) @type)

(trait_declaration
  name: (name) @type)

(base_clause
  [
    (name) @type
    (qualified_name
      (name) @type)
    (relative_name
      (name) @type)
  ])

(class_interface_clause
  [
    (name) @type
    (qualified_name
      (name) @type)
    (relative_name
      (name) @type)
  ])

(use_declaration
  [
    (name) @type
    (qualified_name
      (name) @type)
    (relative_name
      (name) @type)
  ])

(scoped_call_expression
  scope: [
    (name) @type
    (qualified_name
      (name) @type)
    (relative_name
      (name) @type)
  ])

(scoped_property_access_expression
  scope: [
    (name) @type
    (qualified_name
      (name) @type)
    (relative_name
      (name) @type)
  ])

(class_constant_access_expression
  .
  [
    (name) @type
    (qualified_name
      (name) @type)
    (relative_name
      (name) @type)
  ])

(binary_expression
  operator: "instanceof"
  right: [
    (name) @type
    (qualified_name
      (name) @type)
    (relative_name
      (name) @type)
  ])

(class_constant_access_expression
  (_)
  (name) @constant)

((class_constant_access_expression
  (_)
  (name) @keyword)
  (#eq? @keyword "class"))

(const_element
  .
  (name) @constant)

(enum_case
  name: (name) @type.enum.variant)

(object_creation_expression
  [
    (name) @constructor
    (qualified_name
      (name) @constructor)
    (relative_name
      (name) @constructor)
  ])

(attribute
  [
    (name) @attribute
    (qualified_name
      (name) @attribute)
    (relative_name
      (name) @attribute)
  ])

(attribute_group
  [
    "#["
    "]"
  ] @attribute)

; Functions

(function_definition
  name: (name) @function)

(method_declaration
  name: (name) @function.method)

((method_declaration
  name: (name) @constructor)
  (#eq? @constructor "__construct"))

(function_call_expression
  function: [
    (name) @function
    (qualified_name
      (name) @function)
    (relative_name
      (name) @function)
  ])

(function_call_expression
  function: (variable_name) @function)

(member_call_expression
  name: (name) @function.method)

(nullsafe_member_call_expression
  name: (name) @function.method)

(scoped_call_expression
  name: (name) @function.method)

(use_instead_of_clause
  (class_constant_access_expression
    (_)
    (name) @function.method)
  (name) @type)

(use_as_clause
  (class_constant_access_expression
    (_)
    (name) @function.method))

(use_as_clause
  (name) @function.method)

(property_hook
  (name) @keyword.function)

(exit_statement
  "exit" @function.builtin
  "(")

; Members and parameters

(property_element
  name: (variable_name) @variable.other.member)

(scoped_property_access_expression
  name: (variable_name) @variable.other.member)

(member_access_expression
  name: (name) @variable.other.member)

(nullsafe_member_access_expression
  name: (name) @variable.other.member)

(simple_parameter
  name: (variable_name) @variable.parameter)

(variadic_parameter
  name: (variable_name) @variable.parameter)

(property_promotion_parameter
  name: (variable_name) @variable.parameter)

(argument
  name: (name) @variable.parameter)

(declare_directive
  [
    "encoding"
    "strict_types"
    "ticks"
  ] @variable.parameter)

(goto_statement
  (name) @label)

(named_label_statement
  (name) @label)

; Literals

[
  (encapsed_string)
  (heredoc_body)
  (nowdoc_body)
  (shell_command_expression)
  (string)
] @string

[
  (heredoc_end)
  (heredoc_start)
] @label

(nowdoc
  "'" @label)

"<<<" @operator

(escape_sequence) @constant.character.escape

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(boolean) @constant.builtin.boolean

(null) @constant.builtin

[
  (argument_placeholder)
  (variadic_placeholder)
] @operator

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/\\*"))

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/\\*\\*[^*/]"))

; Keywords

[
  "clone"
  "declare"
  "echo"
  "enddeclare"
  "extends"
  "global"
  "goto"
  "implements"
  "insteadof"
  "print"
  "unset"
] @keyword

[
  "fn"
  "function"
] @keyword.function

[
  "class"
  "enum"
  "interface"
  "namespace"
  "trait"
] @keyword.storage.type

[
  "abstract"
  "const"
  "final"
  "private"
  "protected"
  "public"
  "readonly"
  "static"
  (var_modifier)
  (visibility_modifier)
] @keyword.storage.modifier

[
  "exit"
  "return"
  "yield"
] @keyword.control.return

"yield from" @keyword.control.return

[
  "case"
  "default"
  "else"
  "elseif"
  "endif"
  "endswitch"
  "if"
  "match"
  "switch"
] @keyword.control.conditional

[
  "break"
  "continue"
  "do"
  "endfor"
  "endforeach"
  "endwhile"
  "for"
  "foreach"
  "while"
] @keyword.control.repeat

(foreach_statement
  "as" @keyword.control.repeat)

[
  "catch"
  "finally"
  "throw"
  "try"
] @keyword.control.exception

[
  "include"
  "include_once"
  "require"
  "require_once"
  "use"
] @keyword.control.import

(anonymous_function_use_clause
  "use" @keyword.function)

(namespace_use_clause
  "as" @keyword.control.import)

(use_as_clause
  "as" @keyword)

[
  "and"
  "instanceof"
  "new"
  "or"
  "xor"
] @keyword.operator

; Signs

[
  "!"
  "!="
  "!=="
  "%"
  "%="
  "&"
  "&&"
  "&="
  "*"
  "**"
  "**="
  "*="
  "+"
  "++"
  "+="
  "-"
  "--"
  "-="
  "."
  "..."
  ".="
  "/"
  "/="
  "<"
  "<<"
  "<<="
  "<="
  "<=>"
  "<>"
  "="
  "=="
  "==="
  "=>"
  ">"
  ">="
  ">>"
  ">>="
  "?"
  "??"
  "??="
  "@"
  "^"
  "^="
  "|"
  "|="
  "|>"
  "||"
  "~"
  (reference_modifier)
] @operator

(conditional_expression
  ":" @operator)

(by_ref
  "&" @operator)

[
  ","
  "->"
  ":"
  "::"
  ";"
  "?->"
  "\\"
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
  (php_end_tag)
  (php_tag)
] @keyword.directive

; "a $b {$c} ${d}"
(encapsed_string
  [
    "{"
    "}"
  ] @punctuation.special)

(heredoc_body
  [
    "{"
    "}"
  ] @punctuation.special)
