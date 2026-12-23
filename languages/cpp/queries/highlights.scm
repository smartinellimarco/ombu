; inherits: c
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(this) @variable.builtin

((identifier) @variable.other.member
  (#match? @variable.other.member "^m_"))

; Names of spaces

(namespace_identifier) @namespace

((namespace_identifier) @type
  (#match? @type "^[A-Z]"))

(using_declaration
  "namespace"
  [
    (identifier) @namespace
    (qualified_identifier
      name: (identifier) @namespace)
  ])

(namespace_alias_definition
  (nested_namespace_specifier
    (namespace_identifier) @namespace))

; Types

(auto) @type.builtin

(concept_definition
  name: (identifier) @type)

(type_parameter_declaration
  (type_identifier) @type.parameter)

(optional_type_parameter_declaration
  name: (type_identifier) @type.parameter)

(variadic_type_parameter_declaration
  (type_identifier) @type.parameter)

(template_template_parameter_declaration
  (type_parameter_declaration
    (type_identifier) @type.parameter))

((qualified_identifier
  name: (identifier) @type.enum.variant)
  (#match? @type.enum.variant "^[A-Z]"))

; Parameters

(parameter_declaration
  declarator: (reference_declarator
    (identifier) @variable.parameter))

(optional_parameter_declaration
  declarator: (identifier) @variable.parameter)

(optional_parameter_declaration
  declarator: (_
    [
      declarator: (identifier) @variable.parameter
      (identifier) @variable.parameter
    ]))

(variadic_parameter_declaration
  declarator: (variadic_declarator
    (identifier) @variable.parameter))

(variadic_parameter_declaration
  declarator: (reference_declarator
    (variadic_declarator
      (identifier) @variable.parameter)))

; Functions

(call_expression
  function: (qualified_identifier
    name: (identifier) @function))

(call_expression
  function: (qualified_identifier
    name: (qualified_identifier
      name: (identifier) @function)))

(call_expression
  function: (qualified_identifier
    name: (qualified_identifier
      name: (qualified_identifier
        name: (identifier) @function))))

(call_expression
  function: (template_function
    name: (identifier) @function))

(call_expression
  function: (qualified_identifier
    name: (template_function
      name: (identifier) @function)))

(call_expression
  function: (qualified_identifier
    name: (qualified_identifier
      name: (template_function
        name: (identifier) @function))))

(template_method
  name: (field_identifier) @function.method)

(function_declarator
  declarator: (field_identifier) @function.method)

(function_declarator
  declarator: (qualified_identifier
    name: (identifier) @function))

(function_declarator
  declarator: (qualified_identifier
    name: (qualified_identifier
      name: (identifier) @function)))

(function_declarator
  declarator: (qualified_identifier
    name: (qualified_identifier
      name: (qualified_identifier
        name: (identifier) @function))))

(function_declarator
  declarator: (template_function
    name: (identifier) @function))

(operator_name) @function

(operator_name
  "operator" @keyword)

(operator_cast
  "operator" @keyword)

; What makes and what destroys

((class_specifier
  name: (type_identifier) @_class
  body: (field_declaration_list
    [
      (function_definition
        declarator: (function_declarator
          declarator: (identifier) @constructor))
      (declaration
        declarator: (function_declarator
          declarator: (identifier) @constructor))
    ]))
  (#eq? @_class @constructor))

((struct_specifier
  name: (type_identifier) @_class
  body: (field_declaration_list
    [
      (function_definition
        declarator: (function_declarator
          declarator: (identifier) @constructor))
      (declaration
        declarator: (function_declarator
          declarator: (identifier) @constructor))
    ]))
  (#eq? @_class @constructor))

((function_declarator
  declarator: (qualified_identifier
    scope: (namespace_identifier) @_class
    name: (identifier) @constructor))
  (#eq? @_class @constructor))

(destructor_name
  "~" @operator
  (identifier) @constructor)

(new_expression
  type: (type_identifier) @constructor)

(field_initializer
  (field_identifier) @variable.other.member)

(using_declaration
  (qualified_identifier
    name: (identifier) @type)
  (#match? @type "^[A-Z]"))

; Literals

(raw_string_literal) @string

(raw_string_delimiter) @label

(user_defined_literal
  (literal_suffix) @type)

; Keywords

[
  "asm"
  "concept"
  "requires"
  "static_assert"
  "using"
] @keyword

[
  "alignof"
  "decltype"
  "delete"
  "new"
] @keyword.operator

((template_function
  name: (identifier) @keyword.operator)
  (#any-of? @keyword.operator "const_cast" "dynamic_cast" "reinterpret_cast" "static_cast"))

[
  "and"
  "and_eq"
  "bitand"
  "bitor"
  "compl"
  "not"
  "not_eq"
  "or"
  "or_eq"
  "xor"
  "xor_eq"
] @keyword.operator

[
  "class"
  "namespace"
  "template"
  "typename"
] @keyword.storage.type

[
  "consteval"
  "constexpr"
  "constinit"
  "explicit"
  "friend"
  "inline"
  "mutable"
  "virtual"
  (access_specifier)
  (lambda_specifier)
  (virtual_specifier)
] @keyword.storage.modifier

(default_method_clause
  "default" @keyword.storage.modifier)

(delete_method_clause
  "delete" @keyword.storage.modifier)

(pure_virtual_clause) @constant.builtin

[
  "catch"
  "noexcept"
  "throw"
  "try"
] @keyword.control.exception

"co_await" @keyword.control

[
  "co_return"
  "co_yield"
] @keyword.control.return

[
  "import"
  "export"
  "module"
] @keyword.control.import

; Signs

[
  "\"\""
  "->*"
  ".*"
  "<=>"
  "[]"
  "()"
  "^^"
] @operator

[
  "[:"
  ":]"
] @punctuation.bracket

(template_argument_list
  [
    "<"
    ">"
  ] @punctuation.bracket)

(template_parameter_list
  [
    "<"
    ">"
  ] @punctuation.bracket)
