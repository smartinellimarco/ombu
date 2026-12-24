; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(simple_identifier) @variable

((simple_identifier) @type
  (#match? @type "^[A-Z]"))

((simple_identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

; Types
(type_identifier) @type

((type_identifier) @type.builtin
  (#any-of? @type.builtin "Any"
    "AnyObject" "Array" "Bool" "Character" "Dictionary" "Double" "Float" "Int" "Int16" "Int32" "Int64"
    "Int8" "Never" "Optional" "Result" "Self" "Set" "String" "UInt" "UInt16" "UInt32" "UInt64" "UInt8"
    "Void"))

(type_parameter
  .
  (type_identifier) @type.parameter)

(import_declaration
  (identifier
    (simple_identifier) @namespace))

(enum_entry
  name: (simple_identifier) @type.enum.variant)

(prefix_expression
  operation: "."
  target: (simple_identifier) @type.enum.variant)

(switch_pattern
  (pattern
    "."
    .
    (simple_identifier) @type.enum.variant))

(precedence_group_declaration
  (simple_identifier) @type)

(precedence_group_attribute
  .
  (simple_identifier) @variable.other.member)

; Members and parameters
(navigation_suffix
  suffix: (simple_identifier) @variable.other.member)

(class_body
  (property_declaration
    name: (pattern
      bound_identifier: (simple_identifier) @variable.other.member)))

(enum_class_body
  (property_declaration
    name: (pattern
      bound_identifier: (simple_identifier) @variable.other.member)))

(protocol_property_declaration
  name: (pattern
    bound_identifier: (simple_identifier) @variable.other.member))

(key_path_expression
  (simple_identifier) @variable.other.member)

(tuple_type_item
  name: (simple_identifier) @variable.other.member)

(parameter
  external_name: (simple_identifier) @variable.parameter)

(parameter
  name: (simple_identifier) @variable.parameter)

(lambda_parameter
  name: (simple_identifier) @variable.parameter)

(lambda_parameter
  external_name: (simple_identifier) @variable.parameter)

(value_argument_label
  (simple_identifier) @variable.parameter)

(computed_setter
  (simple_identifier) @variable.parameter)

; Functions
(function_declaration
  name: (simple_identifier) @function)

(class_body
  (function_declaration
    name: (simple_identifier) @function.method))

(enum_class_body
  (function_declaration
    name: (simple_identifier) @function.method))

(protocol_function_declaration
  name: (simple_identifier) @function.method)

(call_expression
  .
  (module_selector)?
  .
  (simple_identifier) @function)

((call_expression
  .
  (simple_identifier) @function.builtin)
  (#any-of? @function.builtin "abs"
    "assert" "assertionFailure" "debugPrint" "dump" "fatalError" "max" "min" "precondition"
    "preconditionFailure" "print" "readLine" "sequence" "stride" "swap" "type" "withUnsafePointer" "zip"))

((call_expression
  .
  (module_selector)?
  .
  (simple_identifier) @constructor)
  (#match? @constructor "^[A-Z]"))

(call_expression
  .
  (navigation_expression
    (navigation_suffix
      suffix: (simple_identifier) @function.method)))

(call_expression
  .
  (prefix_expression
    operation: "."
    target: (simple_identifier) @function.method))

((call_expression
  .
  (simple_identifier) @keyword)
  (#eq? @keyword "defer"))

(init_declaration
  "init" @constructor)

(deinit_declaration
  "deinit" @constructor)

(macro_declaration
  (simple_identifier) @function.macro)

(macro_invocation
  "#" @function.macro
  .
  (simple_identifier) @function.macro)

[
  (availability_condition)
  (diagnostic)
  (external_macro_definition)
  (key_path_string_expression)
  (playground_literal)
  (selector_expression)
] @function.macro

(key_path_expression
  "\\" @operator)

(attribute
  "@" @attribute)

(attribute
  .
  "@"
  .
  (user_type
    (type_identifier) @attribute))

[
  "self"
  (super_expression)
] @variable.builtin

(metatype
  [
    "Protocol"
    "Type"
  ] @type.builtin)

((simple_identifier) @variable.builtin
  (#match? @variable.builtin "^\\$[0-9]+$"))

((simple_identifier) @variable.builtin
  (#any-of? @variable.builtin "newValue" "oldValue" "self"))

(statement_label) @label

(module_selector) @namespace

(module_selector
  "::" @punctuation.delimiter)

; Literals
[
  (line_string_literal)
  (multi_line_string_literal)
  (raw_string_literal)
] @string

(interpolated_expression) @none

(str_escaped_char) @constant.character.escape

(line_string_literal
  [
    "\\("
    ")"
  ] @punctuation.special)

(multi_line_string_literal
  [
    "\\("
    ")"
  ] @punctuation.special)

(raw_str_interpolation
  [
    (raw_str_interpolation_start)
    ")"
  ] @punctuation.special)

(regex_literal) @string.regexp

[
  (bin_literal)
  (hex_literal)
  (integer_literal)
  (oct_literal)
] @constant.numeric.integer

(real_literal) @constant.numeric.float

(boolean_literal) @constant.builtin.boolean

[
  (nil_literal)
  (special_literal)
] @constant.builtin

(wildcard_pattern) @variable.builtin

(comment) @comment.line

((comment) @comment.line.documentation
  (#match? @comment.line.documentation "^///"))

(multiline_comment) @comment.block

((multiline_comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/\\*\\*[^*/]"))

[
  (directive)
  (shebang_line)
] @keyword.directive

; Keywords
[
  "_modify"
  "any"
  "associatedtype"
  "didSet"
  "get"
  "operator"
  "set"
  "some"
  "subscript"
  "willSet"
  (where_keyword)
] @keyword

(attribute
  [
    "borrow"
    "inout"
  ] @keyword)

(getter_specifier
  [
    "_read"
    "borrow"
    "borrowing"
    "consuming"
    "read"
    "unsafeAddress"
    "yielding"
  ] @keyword)

(modify_specifier
  [
    "borrowing"
    "consuming"
    "modify"
    "mutate"
    "unsafeMutableAddress"
    "yielding"
  ] @keyword)

[
  "actor"
  "class"
  "enum"
  "extension"
  "let"
  "macro"
  "precedencegroup"
  "protocol"
  "struct"
  "typealias"
  "var"
] @keyword.storage.type

[
  "convenience"
  "distributed"
  "dynamic"
  "indirect"
  "inout"
  "nonisolated"
  "optional"
  "override"
  "required"
  "static"
  "unowned"
  "weak"
  (function_modifier)
  (inheritance_modifier)
  (member_modifier)
  (mutation_modifier)
  (ownership_modifier)
  (parameter_modifier)
  (property_behavior_modifier)
  (property_modifier)
  (visibility_modifier)
] @keyword.storage.modifier

"func" @keyword.function

[
  "is"
  (as_operator)
] @keyword.operator

[
  "async"
  "await"
] @keyword.control

"import" @keyword.control.import

[
  "return"
  "yield"
] @keyword.control.return

[
  "case"
  "fallthrough"
  "guard"
  "if"
  "switch"
  (default_keyword)
  (else)
] @keyword.control.conditional

(enum_entry
  "case" @keyword.storage.type)

[
  "break"
  "continue"
  "for"
  "while"
] @keyword.control.repeat

(for_statement
  "in" @keyword.control.repeat)

(lambda_literal
  "in" @keyword)

(repeat_while_statement
  "repeat" @keyword.control.repeat)

(operator_declaration
  [
    "infix"
    "postfix"
    "prefix"
  ] @keyword.storage.modifier)

(type_parameter_pack
  "each" @keyword)

(value_parameter_pack
  "each" @keyword)

(value_pack_expansion
  "repeat" @keyword)

(type_pack_expansion
  "repeat" @keyword)

[
  "do"
  (catch_keyword)
  (throw_keyword)
  (throws)
  (try_operator)
] @keyword.control.exception

; Signs
[
  "!"
  "!="
  "!=="
  "%"
  "%="
  "&"
  "&&"
  "*"
  "*="
  "+"
  "++"
  "+="
  "-"
  "--"
  "-="
  "->"
  "..."
  "..<"
  "/"
  "/="
  "<"
  "<<"
  "<="
  "="
  "=="
  "==="
  ">"
  ">="
  ">>"
  "?"
  "??"
  "^"
  "|"
  "||"
  "~"
  (bang)
  (custom_operator)
] @operator

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

(ternary_expression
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

(line_string_literal
  ")" @punctuation.special)

(multi_line_string_literal
  ")" @punctuation.special)

; Ownership: what a function does with what it is given

[
  "consume"
  "copy"
  "discard"
  "unsafe"
] @keyword.operator

[
  "isolated"
  "nonsending"
  "sending"
] @keyword.storage.modifier

(array_type
  "of" @keyword.operator)

"as" @keyword.operator

(guard_statement
  "case" @keyword.control.conditional)
