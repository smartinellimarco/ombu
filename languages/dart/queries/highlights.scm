; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @type
  (#match? @type "^_?[A-Z]"))

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

; Types
[
  (type_identifier)
  "Function"
] @type

((type_identifier) @type.builtin
  (#any-of? @type.builtin "BigInt"
    "Function" "Future" "Iterable" "List" "Map" "Never" "Null" "Object" "Record" "Set" "Stream" "String"
    "bool" "double" "dynamic" "int" "num"))

[
  (inferred_type)
  (void_type)
] @type.builtin

(type_parameter
  .
  (type_identifier) @type.parameter)

(class_definition
  name: (identifier) @type)

(enum_declaration
  name: (identifier) @type)

(extension_declaration
  name: (identifier) @type)

(extension_type_declaration
  name: (identifier) @type)

(mixin_declaration
  (identifier) @type)

(mixin_application_class
  .
  (identifier) @type)

(enum_constant
  name: (identifier) @type.enum.variant)

(dotted_identifier_list
  (identifier) @namespace)

(import_specification
  (identifier) @namespace)

(combinator
  (identifier) @variable)

; Members and parameters
(unconditional_assignable_selector
  (identifier) @variable.other.member)

(conditional_assignable_selector
  (identifier) @variable.other.member)

(cascade_selector
  (identifier) @variable.other.member)

(declaration
  (initialized_identifier_list
    (initialized_identifier
      (identifier) @variable.other.member)))

(static_final_declaration
  (identifier) @variable.other.member)

(field_initializer
  (identifier) @variable.other.member)

(constructor_param
  (identifier) @variable.other.member)

(dot_shorthand
  (identifier) @variable.other.member)

(getter_signature
  name: (identifier) @variable.other.member)

(setter_signature
  name: (identifier) @variable.other.member)

(representation_declaration
  name: (identifier) @variable.other.member)

(formal_parameter
  name: (identifier) @variable.parameter)

(super_formal_parameter
  (identifier) @variable.parameter)

(catch_parameters
  (identifier) @variable.parameter)

(named_argument
  (label
    (identifier) @variable.parameter))

(typed_identifier
  (identifier) @variable.parameter)

((static_final_declaration
  (identifier) @constant)
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

; Functions
(function_signature
  name: (identifier) @function)

(method_signature
  (function_signature
    name: (identifier) @function.method))

(declaration
  (function_signature
    name: (identifier) @function.method))

((identifier) @function
  .
  (selector
    .
    (argument_part)))

((identifier) @constructor
  .
  (selector
    .
    (argument_part))
  (#match? @constructor "^_?[A-Z]"))

(selector_expression
  (selector_expression
    (selector
      [
        (conditional_assignable_selector
          (identifier) @function.method)
        (unconditional_assignable_selector
          (identifier) @function.method)
      ]))
  (selector
    .
    (argument_part)))

((cascade_selector
  (identifier) @function.method)
  .
  (argument_part))

(constructor_signature
  name: (identifier) @constructor)

(constant_constructor_signature
  name: (identifier) @constructor)

(factory_constructor_signature
  (identifier) @constructor)

(redirecting_factory_constructor_signature
  (identifier) @constructor)

(new_expression
  (type_identifier) @constructor)

(const_object_expression
  (type_identifier) @constructor)

(constructor_invocation
  .
  (type_identifier) @constructor)

((expression_statement
  (selector_expression
    (identifier) @function.builtin
    .
    (selector
      .
      (argument_part))))
  (#any-of? @function.builtin "identical" "print"))

(annotation
  "@" @attribute
  name: [
    (identifier) @attribute
    (scoped_identifier
      name: (identifier) @attribute)
  ])

[
  (super)
  (this)
] @variable.builtin

(labeled_statement
  .
  (identifier) @label)

(break_statement
  (identifier) @label)

(continue_statement
  (identifier) @label)

; Literals
(string_literal) @string

(escape_sequence) @constant.character.escape

(template_substitution) @none

(template_substitution
  [
    "$"
    "{"
    "}"
  ] @punctuation.special)

(template_substitution
  (identifier_dollar_escaped) @variable)

(symbol_literal) @string.special.symbol

(symbol_literal
  (identifier) @string.special.symbol)

[
  (decimal_integer_literal)
  (hex_integer_literal)
] @constant.numeric.integer

(decimal_floating_point_literal) @constant.numeric.float

[
  (false)
  (true)
] @constant.builtin.boolean

(null_literal) @constant.builtin

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/\\*"))

(documentation_comment) @comment.line.documentation

((documentation_comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/\\*"))

(script_tag) @keyword.directive

; Keywords
[
  "extends"
  "get"
  "implements"
  "native"
  "on"
  "operator"
  "set"
  "with"
  (assert_builtin)
] @keyword

[
  "class"
  "enum"
  "extension"
  "interface"
  "mixin"
  "type"
  "typedef"
  (interface)
  (mixin)
] @keyword.storage.type

[
  "abstract"
  "base"
  "covariant"
  "deferred"
  "external"
  "factory"
  "final"
  "inline"
  "late"
  "required"
  "sealed"
  "static"
  (abstract)
  (base)
  (const_builtin)
  (final_builtin)
  (sealed)
] @keyword.storage.modifier

[
  "as"
  "is"
  "new"
  (as_operator)
] @keyword.operator

[
  "async"
  "async*"
  "await"
  "sync*"
] @keyword.control

[
  "export"
  "hide"
  "import"
  "library"
  "part"
  "show"
  (part_of_builtin)
] @keyword.control.import

(import_specification
  "as" @keyword.control.import)

[
  "return"
  "yield"
] @keyword.control.return

[
  "case"
  "default"
  "else"
  "if"
  "switch"
  "when"
  (case_builtin)
] @keyword.control.conditional

[
  "continue"
  "do"
  "for"
  "while"
  (break_builtin)
] @keyword.control.repeat

(for_loop_parts
  "in" @keyword.control.repeat)

[
  "catch"
  "finally"
  "throw"
  "try"
  (rethrow_builtin)
] @keyword.control.exception

(try_statement
  "on" @keyword.control.exception)

; Signs
[
  "!"
  "%"
  "%="
  "&"
  "&&"
  "&="
  "*="
  "+="
  "-="
  ".."
  "..."
  "/="
  "<"
  "<<"
  "<<="
  "<="
  "="
  "=="
  "=>"
  ">"
  ">="
  ">>"
  ">>="
  ">>>"
  ">>>="
  "?"
  "?.."
  "??"
  "??="
  "^"
  "^="
  "|"
  "|="
  "||"
  "~/="
  (additive_operator)
  (bitwise_operator)
  (equality_operator)
  (increment_operator)
  (logical_and_operator)
  (logical_or_operator)
  (minus_operator)
  (multiplicative_operator)
  (negation_operator)
  (relational_operator)
  (shift_operator)
  (tilde_operator)
] @operator

(is_operator) @keyword.operator

(nullable_type) @operator

[
  ","
  "."
  ":"
  ";"
  "?."
] @punctuation.delimiter

(conditional_expression
  ":" @operator)

[
  "("
  ")"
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

(template_substitution
  [
    "{"
    "}"
  ] @punctuation.special)
