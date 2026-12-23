; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

; Types
[
  (full_type_declaration
    .
    (identifier) @type)
  (incomplete_type_declaration
    .
    (identifier) @type)
  (private_extension_declaration
    .
    (identifier) @type)
  (private_type_declaration
    .
    (identifier) @type)
  (protected_type_declaration
    .
    (identifier) @type)
  (single_protected_declaration
    .
    (identifier) @type)
  (single_task_declaration
    .
    (identifier) @type)
  (subtype_declaration
    .
    (identifier) @type)
  (task_type_declaration
    .
    (identifier) @type)
  (formal_complete_type_declaration
    .
    (identifier) @type)
  (formal_incomplete_type_declaration
    .
    (identifier) @type)
  (protected_body
    .
    (identifier) @type)
  (task_body
    .
    (identifier) @type)
]

(_
  subtype_mark: (identifier) @type)

(_
  subtype_mark: (selected_component
    prefix: (identifier) @namespace
    selector_name: (identifier) @type))

(qualified_expression
  subtype_name: (identifier) @type)

((_
  subtype_mark: (identifier) @type.builtin)
  (#match? @type.builtin "(?i)^(boolean|character|duration|float|integer|long_float|long_integer|long_long_integer|natural|positive|short_integer|string|wide_character|wide_string|wide_wide_character|wide_wide_string)$"
))

(enumeration_type_definition
  (identifier) @type.enum.variant)

; Packages
[
  (package_body
    name: (_) @namespace)
  (package_declaration
    name: (_) @namespace)
  (package_renaming_declaration
    name: (_) @namespace)
  (subunit
    parent_unit_name: (_) @namespace)
  (use_clause
    [
      (identifier)
      (selected_component)
    ] @namespace)
  (with_clause
    [
      (identifier)
      (selected_component)
    ] @namespace)
]

[
  (package_body
    endname: (_) @namespace)
  (package_declaration
    endname: (_) @namespace)
  (generic_instantiation
    generic_name: (_) @namespace)
]

[
  (use_clause
    (selected_component
      (identifier) @namespace))
  (with_clause
    (selected_component
      (identifier) @namespace))
  (package_declaration
    name: (selected_component
      (identifier) @namespace))
  (package_body
    name: (selected_component
      (identifier) @namespace))
]

(generic_instantiation
  "package"
  .
  name: (_) @namespace)

(generic_instantiation
  generic_name: (function_call
    name: (identifier) @namespace))

; Subprograms
[
  (function_specification
    name: (_) @function)
  (procedure_specification
    name: (_) @function)
  (subprogram_body
    endname: (_) @function)
  (entry_declaration
    entry_name: (_) @function)
  (accept_statement
    entry_direct_name: (_) @function)
  (generic_instantiation
    [
      "function"
      "procedure"
    ]
    .
    name: (_) @function)
]

[
  (function_call
    .
    name: (identifier) @function)
  (procedure_call_statement
    name: (identifier) @function)
]

[
  (function_call
    .
    name: (selected_component
      selector_name: (identifier) @function))
  (procedure_call_statement
    name: (selected_component
      selector_name: (identifier) @function))
]

[
  (parameter_specification
    .
    (identifier) @variable.parameter)
  (parameter_specification
    (identifier) @variable.parameter
    .
    ":")
  (discriminant_specification
    .
    (identifier) @variable.parameter)
]

(parameter_association
  (component_choice_list
    (identifier) @variable.parameter))

; Members of a record
[
  (component_declaration
    (identifier) @variable.other.member)
  (record_component_association_list
    (component_choice_list
      (identifier) @variable.other.member))
]

(assignment_statement
  variable_name: (selected_component
    selector_name: (identifier) @variable.other.member))

(object_declaration
  name: (identifier) @constant
  .
  ":"
  .
  "constant")

(number_declaration
  .
  (identifier) @constant)

[
  (exception_declaration
    .
    (identifier) @type)
  (exception_choice
    exception_name: (identifier) @type)
  (raise_statement
    name: (identifier) @type)
]

; X'Length, pragma Inline and with Pre
(attribute_designator) @attribute

(attribute_designator
  (identifier) @attribute)

(tick) @operator

(pragma_g
  .
  "pragma"
  .
  (identifier) @attribute)

(aspect_association
  .
  (identifier) @attribute)

(label
  statement_identifier: (_) @label)

(loop_label
  statement_identifier: (_) @label)

[
  (exit_statement
    loop_name: (_) @label)
  (goto_statement
    label_name: (_) @label)
  (loop_statement
    (identifier) @label
    .)
]

; Literals
(string_literal) @string

(character_literal) @constant.character

(numeric_literal) @constant.numeric.integer

((numeric_literal) @constant.numeric.float
  (#match? @constant.numeric.float "^[0-9_]+[.]"))

((identifier) @constant.builtin.boolean
  (#match? @constant.builtin.boolean "(?i)^(false|true)$"))

(function_specification
  name: (string_literal) @function)

[
  "null"
  (primary_null)
] @constant.builtin

; Keywords
[
  "at"
  "begin"
  "body"
  "declare"
  "delta"
  "digits"
  "do"
  "end"
  "generic"
  "is"
  "of"
  "private"
  "renames"
  "separate"
  "with"
  "abort"
  "accept"
  "delay"
  "requeue"
  "select"
  "terminate"
  "until"
  "others"
] @keyword

[
  "array"
  "entry"
  "package"
  "protected"
  "record"
  "subtype"
  "task"
  "type"
] @keyword.storage.type

[
  "abstract"
  "access"
  "aliased"
  "all"
  "constant"
  "interface"
  "limited"
  "out"
  "overriding"
  "parallel"
  "range"
  "reverse"
  "some"
  "synchronized"
  "tagged"
  (non_empty_mode)
  (general_access_modifier)
] @keyword.storage.modifier

[
  "function"
  "procedure"
] @keyword.function

[
  "pragma"
  (gnatprep_identifier)
  "#else"
  "#elsif"
  "#end"
  "#if"
] @keyword.directive

[
  "and"
  "not"
  "or"
  "xor"
  "new"
  "abs"
  "rem"
  "mod"
] @keyword.operator

(multiplying_operator
  [
    "mod"
    "rem"
  ] @keyword.operator)

(relation_membership
  "in" @keyword.operator)

[
  "case"
  "else"
  "elsif"
  "if"
  "then"
  "when"
] @keyword.control.conditional

[
  (if_statement
    "end" @keyword.control.conditional)
  (case_statement
    [
      "end"
      "is"
    ] @keyword.control.conditional)
]

[
  "exit"
  "for"
  "loop"
  "while"
] @keyword.control.repeat

[
  (loop_statement
    "end" @keyword.control.repeat)
  (loop_parameter_specification
    "in" @keyword.control.repeat)
  (iterator_specification
    "of" @keyword.control.repeat)
  (exit_statement
    "when" @keyword.control.repeat)
]

[
  "exception"
  "raise"
] @keyword.control.exception

(exception_handler
  "when" @keyword.control.exception)

[
  (chunk_specification
    "in" @keyword.control.repeat)
  (entry_index_specification
    "in" @keyword)
]

(target_name) @variable.builtin

(expression
  [
    "and"
    "else"
    "or"
    "then"
  ] @keyword.operator)

"return" @keyword.control.return

(result_profile
  "return" @keyword.function)

(extended_return_statement
  [
    "do"
    "end"
  ] @keyword.control.return)

"goto" @keyword.control

(use_clause
  [
    "use"
    "type"
    "all"
  ] @keyword.control.import)

(with_clause
  [
    "with"
    "limited"
    "private"
  ] @keyword.control.import)

(null_statement
  "null" @keyword)

; Signs
[
  (binary_adding_operator)
  (relational_operator)
  (unary_adding_operator)
  "*"
  "**"
  "/"
  ":="
  "<>"
  "=>"
  ".."
  "|"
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
  "<<"
  ">>"
] @punctuation.bracket

(comment) @comment.line
