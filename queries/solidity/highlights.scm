; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (identifier)
  (yul_identifier)
] @variable

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

((identifier) @variable.builtin
  (#any-of? @variable.builtin "_" "abi" "block" "msg" "super" "this" "tx"))

; Types
(primitive_type) @type.builtin

(type_name
  "mapping" @type.builtin)

(user_defined_type
  (identifier) @type)

(user_defined_type_definition
  name: (identifier) @type)

(type_alias
  (identifier) @type)

(any_source_type) @type

(contract_declaration
  name: (identifier) @type)

(interface_declaration
  name: (identifier) @type)

(library_declaration
  name: (identifier) @type)

(struct_declaration
  name: (identifier) @type)

(enum_declaration
  name: (identifier) @type)

(event_definition
  name: (identifier) @type)

(error_declaration
  name: (identifier) @type)

(emit_statement
  name: (expression
    (identifier) @type))

(revert_statement
  error: (expression
    (identifier) @type))

(catch_clause
  (identifier) @type)

(import_directive
  import_name: (identifier) @type)

(import_directive
  alias: (identifier) @type)

(enum_value) @type.enum.variant

; Members and parameters
(member_expression
  property: (identifier) @variable.other.member)

(call_struct_argument
  name: (identifier) @variable.other.member)

(struct_field_assignment
  name: (identifier) @variable.other.member)

(struct_member
  name: (identifier) @variable.other.member)

(state_variable_declaration
  name: (identifier) @variable.other.member)

((state_variable_declaration
  name: (identifier) @constant)
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

(constant_variable_declaration
  name: (identifier) @constant)

(parameter
  name: (identifier) @variable.parameter)

(event_parameter
  name: (identifier) @variable.parameter)

(error_parameter
  name: (identifier) @variable.parameter)

; Functions
(function_definition
  name: (identifier) @function)

(modifier_definition
  name: (identifier) @function)

(modifier_invocation
  (identifier) @function)

(call_expression
  function: (expression
    (identifier) @function))

((call_expression
  function: (expression
    (identifier) @constructor))
  (#match? @constructor "^[A-Z]"))

(call_expression
  function: (expression
    (member_expression
      property: (identifier) @function.method)))

(call_expression
  function: (expression
    (struct_expression
      type: (expression
        (member_expression
          property: (identifier) @function.method)))))

((call_expression
  function: (expression
    (identifier) @function.builtin))
  (#any-of? @function.builtin "addmod"
    "blockhash" "blobhash" "ecrecover" "gasleft" "keccak256" "mulmod" "ripemd160" "selfdestruct" "sha256"))

((call_expression
  function: (expression
    (identifier) @keyword.control.exception))
  (#any-of? @keyword.control.exception "assert" "require" "revert"))

(new_expression
  name: (type_name
    (user_defined_type
      (identifier) @constructor)))

(yul_function_definition
  .
  "function"
  .
  (yul_identifier) @function)

(yul_function_call
  function: (yul_identifier) @function)

(yul_evm_builtin) @function.builtin

(yul_label
  (identifier) @label)

; Literals
[
  (hex_string_literal)
  (string)
  (unicode_string_literal)
  (yul_hex_string_literal)
  (yul_string_literal)
] @string

(hex_string_literal
  "hex" @string.special)

(unicode_string_literal
  "unicode" @string.special)

[
  (number_literal)
  (yul_decimal_number)
  (yul_hex_number)
] @constant.numeric

(number_unit) @constant.numeric

[
  (false)
  (true)
  (yul_boolean)
] @constant.builtin.boolean

(comment) @comment.line

((comment) @comment.line.documentation
  (#match? @comment.line.documentation "^///([^/]|$)"))

((comment) @comment.block
  (#match? @comment.block "^/\\*"))

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/\\*\\*[^*/]"))

; Directives
[
  "pragma"
  "solidity"
] @keyword.directive

[
  (pragma_value)
  (solidity_version)
] @string.special

(solidity_version_comparison_operator) @operator

; Keywords
[
  "assembly"
  "emit"
  "let"
  (unchecked)
] @keyword

[
  "constructor"
  "fallback"
  "function"
  "modifier"
  "receive"
] @keyword.function

[
  "contract"
  "enum"
  "error"
  "event"
  "interface"
  "library"
  "struct"
  "type"
  "var"
] @keyword.storage.type

[
  "abstract"
  "anonymous"
  "calldata"
  "constant"
  "indexed"
  "is"
  "memory"
  "storage"
  (immutable)
  (state_mutability)
  (virtual)
  (visibility)
] @keyword.storage.modifier

(override_specifier
  "override" @keyword.storage.modifier)

(state_variable_declaration
  (state_location) @keyword.storage.modifier)

(constructor_definition
  [
    "internal"
    "payable"
    "public"
  ] @keyword.storage.modifier)

(using_directive
  "global" @keyword.storage.modifier)

(layout_specifier
  [
    "at"
    "layout"
  ] @keyword.storage.modifier)

(payable_conversion_expression
  "payable" @type.builtin)

(meta_type_expression
  "type" @keyword.operator)

[
  "delete"
  "new"
] @keyword.operator

[
  "case"
  "default"
  "else"
  "if"
  "switch"
] @keyword.control.conditional

[
  "do"
  "for"
  "while"
  (yul_break)
  (yul_continue)
] @keyword.control.repeat

[
  (break_statement)
  (continue_statement)
] @keyword.control.repeat

(using_directive
  "for" @keyword.control.import)

[
  "return"
  "returns"
  (yul_leave)
] @keyword.control.return

[
  "catch"
  "revert"
  "try"
] @keyword.control.exception

[
  "as"
  "from"
  "import"
  "using"
] @keyword.control.import

; Signs
[
  "!"
  "!="
  "%"
  "%="
  "&"
  "&&"
  "&="
  "*"
  "**"
  "*="
  "+"
  "++"
  "+="
  "-"
  "--"
  "-="
  "->"
  "/"
  "/="
  ":="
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
  "^"
  "^="
  "|"
  "|="
  "||"
  "~"
  (user_definable_operator)
] @operator

(ternary_expression
  [
    "?"
    ":"
  ] @keyword.control.conditional)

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

(ternary_expression
  ":" @keyword.control.conditional)
