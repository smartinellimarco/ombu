; From Helix (MPL-2.0).

(identifier) @variable

; What is declared
(function_signature
  (identifier) @function)

(function_signature_for_trait
  (identifier) @function)

(function_parameter
  (identifier) @variable.parameter)

(constant_definition
  (identifier) @constant)

[
  (fungible_token_definition
    (identifier) @variable)
  (mapping_definition
    (identifier) @variable)
  (non_fungible_token_definition
    (identifier) @variable)
  (variable_definition
    (identifier) @variable)
]

(trait_definition
  (identifier) @type)

(trait_implementation
  trait_name: (identifier) @type)

(trait_usage
  trait_name: (identifier) @type)

(trait_usage
  trait_alias: (identifier) @type)

(trait_type
  (identifier) @type)

[
  (tuple_lit
    key: (identifier) @variable.other.member)
  (tuple_type
    key: (identifier) @variable.other.member)
  (tuple_type_for_trait
    key: (identifier) @variable.other.member)
]

(native_type) @type.builtin

(response_type
  "response" @type.builtin)

[
  (ascii_string_type)
  (buffer_type)
  (utf8_string_type)
] @type.builtin

[
  (optional_type
    "optional" @type.builtin)
  (list_type
    "list" @type.builtin)
]

; Calls
(contract_function_call
  operator: (identifier) @function)

(native_identifier) @function.builtin

((native_identifier) @operator
  (#any-of? @operator "*" "+" "-" "/" "<" "<=" ">" ">="))

((basic_native_form
  operator: (native_identifier) @keyword.operator)
  (#any-of? @keyword.operator "and" "mod" "not" "or" "xor"))

((basic_native_form
  operator: (native_identifier) @keyword.control.conditional)
  (#any-of? @keyword.control.conditional "if" "match"))

((basic_native_form
  operator: (native_identifier) @keyword.control)
  (#eq? @keyword.control "begin"))

((basic_native_form
  operator: (native_identifier) @keyword.control.exception)
  (#any-of? @keyword.control.exception "asserts!"
    "try!" "unwrap!" "unwrap-err!" "unwrap-err-panic" "unwrap-panic"))

((basic_native_form
  operator: (native_identifier) @_call
  .
  (_)
  .
  [
    (identifier)
    (native_identifier)
  ] @function)
  (#eq? @_call "contract-call?"))

(list_lit_token) @function.builtin

(allowance_identifier) @function.builtin

[
  "as-contract"
  "as-contract?"
  "restrict-assets?"
] @function.builtin

"let" @keyword

[
  (some_lit
    "some" @type.enum.variant)
  (response_lit
    [
      "err"
      "ok"
    ] @type.enum.variant)
]

; Declarations
[
  "impl-trait"
  "use-trait"
] @keyword.control.import

[
  "define-private"
  "define-public"
  "define-read-only"
] @keyword.function

[
  "define-constant"
  "define-data-var"
  "define-fungible-token"
  "define-map"
  "define-non-fungible-token"
  "define-trait"
] @keyword.storage.type

; Literals
[
  (int_lit)
  (uint_lit)
] @constant.numeric.integer

(bool_lit) @constant.builtin.boolean

(none_lit) @constant.builtin

[
  (ascii_string_lit)
  (utf8_string_lit)
] @string

(escape_sequence) @constant.character.escape

(buffer_lit) @constant.numeric

[
  (contract_principal_lit)
  (standard_principal_lit)
] @namespace

(contract_principal_lit
  (identifier) @namespace)

(global) @variable.builtin

; Signs
[
  ","
  "."
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "{"
  "}"
] @punctuation.bracket

(trait_type
  [
    "<"
    ">"
  ] @punctuation.bracket)

(comment) @comment.line
