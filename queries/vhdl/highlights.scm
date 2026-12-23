; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

; Types and what is made one of
(library_type) @type.builtin

(_
  type: (identifier) @type)

(_
  type: (name
    .
    (identifier) @type))

(_
  view: (_) @type)

(entity_declaration
  entity: (_) @type)

(end_entity
  entity: (_) @type)

(architecture_definition
  architecture: (_) @type)

(architecture_definition
  entity: (name
    (_) @type))

(end_architecture
  architecture: (_) @type)

(component_declaration
  component: (_) @type)

(end_component
  component: (_) @type)

(component_instantiation_statement
  component: (name
    (_) @type))

(instantiated_unit
  entity: (name
    (_) @type))

(instantiated_unit
  architecture: (_) @type)

(end_record
  (identifier) @type)

; Libraries and packages
(library_namespace) @namespace

(_
  library: (_) @namespace)

(_
  package: (_) @namespace)

(_
  configuration: (_) @namespace)

; Functions
[
  (library_function)
  (attribute_function)
  (attribute_impure_function)
  (attribute_pure_function)
] @function.builtin

(_
  function: (_) @function)

(_
  procedure: (_) @function)

(procedure_call_statement
  (name
    .
    (identifier) @function))

(concurrent_procedure_call_statement
  (name
    .
    (identifier) @function))

; Members, parameters and constants
(selection
  (identifier) @variable.other.member)

(element_declaration
  (identifier_list
    (_) @variable.other.member))

(_
  generic: (_) @variable.parameter)

(interface_declaration
  (identifier_list
    (_) @variable.parameter))

(interface_signal_declaration
  (identifier_list
    (_) @variable.parameter))

(interface_constant_declaration
  (identifier_list
    (_) @variable.parameter))

(interface_variable_declaration
  (identifier_list
    (_) @variable.parameter))

(association_element
  (name
    .
    (_) @variable.parameter)
  .
  "=>")

(identifier_list
  constant: (_) @constant)

(enumeration_literal
  constant: (_) @type.enum.variant)

(_
  attribute: (_) @attribute)

[
  (attribute_mode_view)
  (attribute_range)
  (attribute_signal)
  (attribute_subtype)
  (attribute_type)
  (attribute_value)
  (library_attribute)
] @attribute

; Literals
[
  (decimal_integer)
  (based_integer)
  (bit_string_value)
] @constant.numeric.integer

[
  (decimal_float)
  (based_float)
] @constant.numeric.float

[
  (based_base)
  (bit_string_base)
  (bit_string_length)
] @constant.numeric

[
  (library_constant_unit)
  (unit)
] @type.builtin

[
  (string_literal)
  (string_literal_std_logic)
] @string

[
  (character_literal)
  (library_constant_character)
  (library_constant_std_logic)
] @constant.character

(library_constant_boolean) @constant.builtin.boolean

[
  (ALL)
  (DEFAULT)
  (OPEN)
  (OTHERS)
  (library_constant)
  (library_constant_debug)
  "<>"
  "null"
] @constant.builtin

(line_comment) @comment.line

(block_comment) @comment.block

(label) @label

; Keywords
[
  "access"
  "after"
  "assert"
  "begin"
  "block"
  "body"
  "bus"
  "disconnect"
  "end"
  "force"
  "generate"
  "generic"
  "guarded"
  "is"
  "label"
  "literal"
  "map"
  "new"
  "null"
  "of"
  "on"
  "parameter"
  "port"
  "process"
  "property"
  "range"
  "reject"
  "release"
  "report"
  "sequence"
  "severity"
  "transport"
  "unaffected"
  "until"
  "use"
  "vunit"
  "wait"
] @keyword

[
  "function"
  "procedure"
] @keyword.function

[
  "alias"
  "architecture"
  "array"
  "attribute"
  "component"
  "configuration"
  "constant"
  "context"
  "entity"
  "file"
  "group"
  "library"
  "package"
  "record"
  "signal"
  "subtype"
  "type"
  "units"
  "variable"
  "view"
] @keyword.storage.type

[
  "buffer"
  "impure"
  "inertial"
  "inout"
  "linkage"
  "out"
  "postponed"
  "private"
  "protected"
  "pure"
  "register"
  "shared"
  (mode)
] @keyword.storage.modifier

[
  "downto"
  "mod"
  "not"
  "rem"
  "to"
  (logical_operator)
  (shift_operator)
  (unary_operator)
] @keyword.operator

[
  "case"
  "elsif"
  "if"
  "select"
  "then"
  "when"
  "with"
] @keyword.control.conditional

(else_expression
  "else" @keyword.control.conditional)

(else_expression_or_unaffected
  "else" @keyword.control.conditional)

(else_generate
  "else" @keyword.control.conditional)

(else_statement
  "else" @keyword.control.conditional)

(else_waveform
  "else" @keyword.control.conditional)

(end_if
  "end" @keyword.control.conditional)

(end_case
  "end" @keyword.control.conditional)

[
  "exit"
  "loop"
  "next"
  "while"
] @keyword.control.repeat

(for_loop
  "for" @keyword.control.repeat)

(parameter_specification
  "in" @keyword.control.repeat)

(end_loop
  "end" @keyword.control.repeat)

(timeout_clause
  "for" @keyword)

(block_configuration
  "for" @keyword)

(component_configuration
  "for" @keyword)

(configuration_specification
  "for" @keyword)

(end_for
  [
    "end"
    "for"
  ] @keyword)

"return" @keyword.control.return

(function_specification
  "return" @keyword.function)

(library_clause
  "library" @keyword.control.import)

(use_clause
  "use" @keyword.control.import)

(null_statement
  "null" @keyword)

(subprogram_end
  "end" @keyword.function)

(end_architecture
  "end" @keyword.storage.type)

(end_component
  "end" @keyword.storage.type)

(end_entity
  "end" @keyword.storage.type)

(end_package
  "end" @keyword.storage.type)

(end_package_body
  "end" @keyword.storage.type)

(end_record
  "end" @keyword.storage.type)

; Directives
[
  (directive_body)
  (directive_constant_builtin)
  (directive_error)
  (directive_protect)
  (directive_warning)
  (else_conditional_analysis)
  (elsif_conditional_analysis)
  (end_conditional_analysis)
  (error_directive)
  (if_conditional_analysis)
  (protect_directive)
  (user_directive)
  (warning_directive)
] @keyword.directive

(if_conditional_analysis
  [
    "if"
    "then"
  ] @keyword.directive)

(elsif_conditional_analysis
  [
    "elsif"
    "then"
  ] @keyword.directive)

(else_conditional_analysis
  "else" @keyword.directive)

(end_conditional_analysis
  [
    "end"
    "if"
  ] @keyword.directive)

; Signs
[
  "*"
  "/"
  "=>"
  "|"
  (adding_operator)
  (condition_conversion)
  (exponentiate)
  (multiplying_operator)
  (relational_operator)
  (sign)
  (signal_assignment)
  (variable_assignment)
] @operator

[
  "'"
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "<<"
  ">>"
  "["
  "]"
] @punctuation.bracket

"@" @punctuation.special
