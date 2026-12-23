; From nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

(const_var_declarations
  name: (identifier) @constant)

(function_definition
  name: (function_name) @function)

(parameter) @variable.parameter

(function_application
  function: (identifier) @function)

(method_call
  method_name: (identifier) @function.method)

[
  (hole_type)
  (underscore)
] @variable.builtin

((parameter) @variable.builtin
  (#eq? @variable.builtin "_"))

; Types
(type_identifier) @type

(type_variables_list
  (type_identifier) @type.parameter)

[
  (primitive_type)
  (unit_type)
  (var)
] @type.builtin

; Words
"#include" @keyword.control.import

(include_path) @string.special.path

(pragma_directive
  [
    "#pragma"
    "allow-post-modification"
    "compute-asm-ltr"
    "not-version"
    "test-version-set"
    "version"
  ] @keyword.directive)

(version) @constant.numeric

[
  "const"
  "global"
  "type"
] @keyword.storage.type

[
  "impure"
  "method_id"
  (inline)
] @keyword.storage.modifier

[
  "asm"
  "forall"
] @keyword

"return" @keyword.control.return

[
  "else"
  "elseif"
  "elseifnot"
  "if"
  "ifnot"
] @keyword.control.conditional

[
  "do"
  "repeat"
  "until"
  "while"
] @keyword.control.repeat

[
  "catch"
  "try"
] @keyword.control.exception

; Values
(number) @constant.numeric.integer

[
  (asm_instruction)
  (multiline_asm_instruction)
  (string)
] @string

; "text"H
(string_type) @type.builtin

; Signs
[
  "!="
  "%"
  "%="
  "&"
  "&="
  "*"
  "*="
  "+"
  "+="
  "-"
  "-="
  "/"
  "/%"
  "/="
  ":"
  "<"
  "<<"
  "<<="
  "<="
  "<=>"
  "="
  "=="
  ">"
  ">="
  ">>"
  ">>="
  "?"
  "^"
  "^%"
  "^%="
  "^/"
  "^/="
  "^="
  "^>>"
  "^>>="
  "|"
  "|="
  "~"
  "~%"
  "~%="
  "~/"
  "~/="
  "~>>"
  "~>>="
] @operator

"->" @punctuation.delimiter

[
  ","
  "."
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "()"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^\\{-"))
