; inherits: _soql,_sosl
; From nvim-treesitter (Apache-2.0).

; Types

(type_identifier) @type

((type_identifier) @type.builtin
  (#match? @type.builtin
    "^(?i:Blob|Boolean|Date|Datetime|Decimal|Double|Id|Integer|List|Long|Map|Object|SObject|Set|String|Time)$"))

[
  (boolean_type)
  (void_type)
] @type.builtin

(java_type) @keyword

(class_declaration
  name: (identifier) @type)

(enum_declaration
  name: (identifier) @type)

(interface_declaration
  name: (identifier) @type)

(trigger_declaration
  object: (identifier) @type)

(type_parameter
  (type_identifier) @type.parameter)

; Without its types read, a name with a capital is a class
((field_access
  object: (identifier) @type)
  (#match? @type "^[A-Z]"))

((method_invocation
  object: (identifier) @type)
  (#match? @type "^[A-Z]"))

; Members and parameters

(field_declaration
  declarator: (variable_declarator
    name: (identifier) @variable.other.member))

(field_access
  field: (identifier) @variable.other.member)

((field_access
  field: (identifier) @keyword.storage.type)
  (#match? @keyword.storage.type "^(?i:class)$"))

(annotation_key_value
  key: (identifier) @variable.other.member)

; upsert accounts Slug__c
(dml_expression
  upsert_key: [
    (type_identifier) @variable.other.member
    (scoped_type_identifier
      (type_identifier) @variable.other.member
      .)
  ])

; new Account(Name = 'a')
(object_creation_expression
  arguments: (argument_list
    (assignment_expression
      left: (identifier) @variable.other.member)))

(formal_parameter
  name: (identifier) @variable.parameter)

((identifier) @constant
  (#match? @constant "^_*[A-Z][A-Z0-9_]+$")
  (#not-has-parent? @constant "count_expression"
    "dotted_identifier" "field_identifier" "field_list" "function_expression" "sobject_return"
    "storage_identifier" "type_of_clause" "when_expression"))

(enum_constant
  name: (identifier) @type.enum.variant)

(switch_label
  (identifier) @type.enum.variant)

; Functions

(method_declaration
  name: (identifier) @function.method)

(method_invocation
  name: (identifier) @function.method)

(trigger_declaration
  name: (identifier) @function)

(constructor_declaration
  name: (identifier) @constructor)

(object_creation_expression
  type: [
    (type_identifier) @constructor
    (generic_type
      .
      (type_identifier) @constructor)
    (scoped_type_identifier
      (type_identifier) @constructor
      .)
  ])

(array_creation_expression
  type: (generic_type
    .
    (type_identifier) @constructor))

(map_creation_expression
  type: (generic_type
    .
    (type_identifier) @constructor))

"System.runAs" @function.builtin

(annotation
  "@" @attribute
  name: [
    (identifier) @attribute
    (scoped_identifier
      (identifier) @attribute)
  ])

[
  "Package"
  "Request"
  "Version"
  (super)
  (this)
] @variable.builtin

; Literals

(multi_line_string_literal) @string

(decimal_floating_point_literal) @constant.numeric.float

(version_number) @constant.numeric.float

(version_number
  "." @constant.numeric.float)

(line_comment) @comment.line

(block_comment) @comment.block

((block_comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/\\*\\*[^*/]"))

; Keywords

[
  "as"
  "extends"
  "implements"
  "on"
  (all_rows_clause)
  (dml_security_mode)
  (dml_type)
  (trigger_event)
] @keyword

[
  "instanceof"
  "new"
] @keyword.operator

[
  "class"
  "enum"
  "interface"
  "trigger"
] @keyword.storage.type

[
  "static"
  (modifier)
] @keyword.storage.modifier

[
  "get"
  "set"
] @keyword.function

"return" @keyword.control.return

[
  "else"
  "if"
  "switch"
  "when"
] @keyword.control.conditional

(switch_expression
  "on" @keyword.control.conditional)

[
  "break"
  "continue"
  "do"
  "for"
  "while"
] @keyword.control.repeat

[
  "catch"
  "finally"
  "throw"
  "try"
] @keyword.control.exception

; Signs

[
  "!"
  "!=="
  "%"
  "&"
  "&&"
  "*"
  "+"
  "-"
  "/"
  "<<"
  "=="
  "==="
  "=>"
  ">>"
  ">>>"
  "?"
  "??"
  "^"
  "|"
  "||"
  "~"
  (assignment_operator)
  (update_operator)
] @operator

[
  ";"
  (safe_navigation_operator)
] @punctuation.delimiter

(ternary_expression
  ":" @operator)

(enhanced_for_statement
  ":" @keyword.control.repeat)

(bound_apex_expression
  ":" @punctuation.special)

[
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(type_arguments
  [
    "<"
    ">"
  ] @punctuation.bracket)

(type_parameters
  [
    "<"
    ">"
  ] @punctuation.bracket)
