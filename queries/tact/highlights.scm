; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

(self) @variable.builtin

((identifier) @constant.builtin
  (#any-of? @constant.builtin "ReserveAddOriginalBalance"
    "ReserveAllExcept" "ReserveAtMost" "ReserveBounceIfActionFail" "ReserveExact" "ReserveInvertSign"
    "SendBounceIfActionFail" "SendDefaultMode" "SendDestroyIfZero" "SendIgnoreErrors" "SendOnlyEstimateFee"
    "SendPayGasSeparately" "SendRemainingBalance" "SendRemainingValue")
  (#is-not? local))

(parameter
  name: (identifier) @variable.parameter)

(asm_arrangement_args
  (identifier) @variable.parameter)

; Fields
(field
  name: (identifier) @variable.other.member)

(field_access_expression
  name: (identifier) @variable.other.member)

(storage_variable
  name: (identifier) @variable.other.member)

(instance_argument
  name: (identifier) @variable.other.member)

(destruct_bind
  name: (identifier) @variable.other.member)

[
  (global_constant
    name: (identifier) @constant)
  (storage_constant
    name: (identifier) @constant)
]

; Functions
[
  (func_identifier)
  (tvm_instruction)
] @function

(tvm_instruction) @function.builtin

(asm_function
  name: (identifier) @function)

(global_function
  name: (identifier) @function)

(native_function
  name: (identifier) @function)

(static_call_expression
  name: (identifier) @function)

((static_call_expression
  name: (identifier) @function.builtin)
  (#any-of? @function.builtin "abs"
    "beginCell" "beginComment" "beginString" "beginStringFromBuilder" "beginTailString" "cell"
    "checkDataSignature" "checkSignature" "contractAddress" "contractAddressExt" "dump" "emit" "emptyCell"
    "getConfigParam" "max" "min" "myAddress" "myBalance" "nativePrepareRandom" "nativeRandom"
    "nativeRandomInterval" "nativeRandomize" "nativeRandomizeLt" "nativeReserve" "nativeThrowUnless"
    "nativeThrowWhen" "newAddress" "now" "pow" "random" "randomInt" "require" "send" "sender" "sha256"
    "throw" "ton")
  (#is-not? local))

(storage_function
  name: (identifier) @function.method)

(method_call_expression
  name: (identifier) @function.method)

; Types
(type_identifier) @type

(contract
  name: (identifier) @type)

(trait
  name: (identifier) @type)

(trait_list
  (identifier) @type)

[
  (codeOf
    name: (identifier) @type)
  (initOf
    name: (identifier) @type)
]

(instance_expression
  name: (identifier) @constructor)

((type_identifier) @type.builtin
  (#any-of? @type.builtin "Address"
    "Bool" "Builder" "Cell" "Context" "Int" "SendParameters" "Slice" "StateInit" "StdAddress" "String"
    "StringBuilder" "VarAddress"))

(tlb_serialization
  type: (identifier) @type.builtin)

[
  (bounced_type
    "bounced" @type.builtin)
  (map_type
    "map" @type.builtin)
  (set_type
    "set" @type.builtin)
]

; Literals
[
  (asm_string)
  (string)
] @string

(import
  name: (string) @string.special.path)

(escape_sequence) @constant.character.escape

[
  (asm_bin_bitstring)
  (asm_boc_hex)
  (asm_hex_bitstring)
  (asm_integer)
  (integer)
] @constant.numeric.integer

(boolean) @constant.builtin.boolean

(null) @constant.builtin

[
  (asm_control_register)
  (asm_stack_register)
] @variable.builtin

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/[*][*][^*/]"))

((comment) @comment.line.documentation
  (#match? @comment.line.documentation "^///([^/]|$)"))

; Keywords
[
  "@interface"
  "@name"
] @attribute

"import" @keyword.control.import

[
  "else"
  "if"
] @keyword.control.conditional

[
  "do"
  "foreach"
  "repeat"
  "until"
  "while"
] @keyword.control.repeat

(foreach_statement
  "in" @keyword.control.repeat)

[
  "catch"
  "try"
] @keyword.control.exception

"return" @keyword.control.return

[
  "asm"
  "bounced"
  "external"
  "fun"
  "init"
  "native"
  "receive"
] @keyword.function

[
  "const"
  "contract"
  "let"
  "message"
  "primitive"
  "struct"
  "trait"
] @keyword.storage.type

[
  "abstract"
  "extends"
  "get"
  "inline"
  "mutates"
  "override"
  "virtual"
] @keyword.storage.modifier

[
  "as"
  "codeOf"
  "initOf"
] @keyword.operator

"with" @keyword

(bounced_type
  "bounced" @type.builtin)

; Signs
[
  "!"
  "!!"
  "!="
  "%"
  "%="
  "&"
  "&&"
  "&&="
  "&="
  "*"
  "*="
  "+"
  "+="
  "-"
  "-="
  "->"
  "/"
  "/="
  "<"
  "<<"
  "<<="
  "<="
  "="
  "=="
  ">"
  ">="
  ">>"
  ">>="
  "?"
  "^"
  "^="
  "|"
  "|="
  "||"
  "||="
  "~"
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
  "{"
  "}"
  "<{"
  "}>"
  "}>CONT"
  "}>c"
  "}>s"
] @punctuation.bracket

[
  (bounced_type
    [
      "<"
      ">"
    ] @punctuation.bracket)
  (generic_parameter_list
    [
      "<"
      ">"
    ] @punctuation.bracket)
  (map_type
    [
      "<"
      ">"
    ] @punctuation.bracket)
  (set_type
    [
      "<"
      ">"
    ] @punctuation.bracket)
]
