; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (ct_ident)
  (hash_ident)
  (ident)
] @variable

(at_ident) @function.macro

[
  (const_ident)
  (ct_const_ident)
] @constant

; Modules and types
(module_resolution
  (ident) @namespace)

(module_declaration
  (path_ident
    (ident) @namespace))

(import_path
  (path_ident
    (ident) @namespace))

[
  (ct_type_ident)
  (type_ident)
] @type

(base_type_name) @type.builtin

(generic_param_list
  [
    (const_ident)
    (type_ident)
  ] @type.parameter)

(generic_param_list
  group: _ @type.parameter)

(enum_constant
  name: (const_ident) @type.enum.variant)

; Members and parameters
(access_ident
  (ident) @variable.other.member)

(struct_member_declaration
  (ident) @variable.other.member)

(struct_member_declaration
  (identifier_list
    (ident) @variable.other.member))

(bitstruct_member_declaration
  (ident) @variable.other.member)

(param
  name: (_) @variable.parameter)

(enum_param
  name: (ident) @variable.parameter)

(trailing_block_param
  (at_ident) @variable.parameter)

(call_arg_list
  (call_arg
    name: (_) @variable.parameter))

((ident) @variable.builtin
  (#eq? @variable.builtin "self"))

; Functions
(func_header
  name: (_) @function)

(func_header
  method_type: (_)
  name: (_) @function.method)

(macro_header
  name: (_) @function.macro)

(macro_header
  method_type: (_)
  name: (_) @function.macro)

(call_expr
  function: (ident_expr
    (ident) @function))

(call_expr
  function: (ident_expr
    (at_ident) @function.macro))

(call_expr
  function: (ident_expr
    (ct_ident) @function.builtin))

(call_expr
  function: (trailing_generic_expr
    argument: (ident_expr
      (ident) @function)))

(call_expr
  function: (field_expr
    field: (access_ident
      [
        (at_ident)
        (ident)
      ] @function.method)))

(call_expr
  function: (type_access_expr
    field: (access_ident
      [
        (at_ident)
        (ident)
      ] @function.method)))

(call_expr
  function: (builtin) @function.builtin)

(asm_instr
  [
    (ident)
    "int"
  ] @function.builtin)

(attribute
  name: (_) @attribute)

[
  (at_type_ident)
  (call_inline_attributes)
] @attribute

(type_suffix
  (at_ident) @attribute)

(label
  (const_ident) @label)

(label_target
  (const_ident) @label)

; Literals
[
  (raw_string_literal)
  (string_literal)
] @string

(char_literal) @constant.character

(escape_sequence) @constant.character.escape

[
  (bytes_literal)
  (integer_literal)
] @constant.numeric.integer

(real_literal) @constant.numeric.float

[
  "true"
  "false"
] @constant.builtin.boolean

[
  (builtin_const)
  "null"
] @constant.builtin

(line_comment) @comment.line

(block_comment) @comment.block

(doc_comment) @comment.block.documentation

(doc_comment_contract
  name: (_) @attribute)

(doc_comment_contract
  parameter: [
    (ct_ident)
    (hash_ident)
    (ident)
  ] @variable.parameter)

; Keywords
[
  "asm"
  "defer"
] @keyword

[
  "fn"
  "macro"
] @keyword.function

[
  "alias"
  "attrdef"
  "attrmacro"
  "bitstruct"
  "cenum"
  "constdef"
  "constset"
  "distinct"
  "enum"
  "excuse"
  "faultdef"
  "faultset"
  "interface"
  "module"
  "struct"
  "typedef"
  "union"
  "var"
] @keyword.storage.type

[
  "const"
  "extern"
  "inline"
  "static"
  "tlocal"
] @keyword.storage.modifier

"import" @keyword.control.import

[
  "case"
  "default"
  "else"
  "if"
  "nextcase"
  "switch"
] @keyword.control.conditional

[
  "break"
  "continue"
  "do"
  "for"
  "foreach"
  "foreach_r"
  "while"
] @keyword.control.repeat

"return" @keyword.control.return

[
  "assert"
  "catch"
  "try"
] @keyword.control.exception

"lengthof" @keyword.operator

[
  "$Typefrom"
  "$Typeof"
  "$assert"
  "$case"
  "$default"
  "$defined"
  "$echo"
  "$else"
  "$embed"
  "$endfor"
  "$endforeach"
  "$endif"
  "$endswitch"
  "$error"
  "$eval"
  "$exec"
  "$expand"
  "$feat"
  "$feature"
  "$for"
  "$foreach"
  "$if"
  "$include"
  "$reflect"
  "$stringify"
  "$switch"
  "$vaarg"
] @keyword.directive

; Signs
[
  "!!"
  "!"
  "!="
  "%"
  "%="
  "&"
  "&&"
  "&&&"
  "&="
  "*"
  "*="
  "+"
  "++"
  "+++"
  "+++="
  "+="
  "-"
  "--"
  "-="
  ".."
  "..."
  "/"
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
  "?"
  "?:"
  "??"
  "???"
  "^"
  "^="
  "|"
  "|="
  "||"
  "|||"
  "~"
] @operator

[
  ","
  "."
  ":"
  "::"
  ";"
] @punctuation.delimiter

(ternary_expr
  ":" @operator)

(range_expr
  ":" @operator)

[
  "("
  ")"
  ">]"
  "["
  "[<"
  "]"
  "{"
  "}"
] @punctuation.bracket
