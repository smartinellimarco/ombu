(symbol) @variable

((symbol) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

; Numbers

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "^([0-9][0-9_]*([.eE])|0[xX][0-9a-fA-F.]+[pP])"))

; What an instruction, a label, a macro and a function are called

(instruction
  name: (symbol) @keyword.operator)

(macro_call
  name: (symbol) @function.macro)

; A macro with no arguments is written as an instruction is, in small letters or with a `_`
((instruction
  name: (symbol) @function.macro)
  (#match? @function.macro "[a-z_]"))

(label
  name: (symbol) @label)

(suffix) @attribute

; CALL runtime·f(SB)
((operand
  (symbol) @function
  .
  (linkage)?
  .
  (group
    .
    (symbol) @_base .))
  (#eq? @_base "SB"))

((immediate
  (symbol) @function)
  .
  (linkage)?
  .
  (group
    .
    (symbol) @_base .)
  (#eq? @_base "SB"))

((instruction
  name: (symbol) @_jump
  (operand
    .
    (symbol) @label .) .)
  (#match? @_jump "^(B[A-Z]*|CB?N?ZW?|J[A-Z]+|TBN?Z|LOOP[A-Z]*)$"))

(linkage
  (symbol) @attribute)

(linkage
  [
    "<"
    "<>"
    ">"
  ] @punctuation.special)

(data
  name: (operand
    .
    (symbol) @constant))

; a+8(FP) is an argument, and a-8(SP) a local
((operand
  .
  (symbol) @variable.parameter
  .
  [
    "+"
    "-"
  ]
  .
  (number)
  .
  (group
    .
    (symbol) @_base .))
  (#eq? @_base "FP"))

; Registers, by the names each processor gives them

((symbol) @variable.builtin
  (#match? @variable.builtin
    "^([ABCD][XLH]|[BS]PB?|[SD]IB?|[C-GS]S|[CDT]R[0-9]+|R[0-9]+[BWL]?|(AR|CR|F|FA|FCC|FCR|FCSR|FS|FT|PN|VS|[AC-HKMPS-Z])[0-9]+|ACC[0-3]|CTR|FCR|FP|FPCR|FPSR|GP|HI|LO|LR|PC|RA|RSB|RSP|SB|SPR|TLS|TP|VRSAVE|XER|ZERO|ZR|ZA|ZT0|g)$"))

((source_file
  .
  (instruction
    name: (symbol) @variable.builtin .) .)
  (#match? @variable.builtin
    "^([ABCD][XLH]|[BS]PB?|[SD]IB?|R[0-9]+[BWL]?|(AR|CR|F|FCC|FT|PN|VS|[AC-HKMPS-Z])[0-9]+|CTR|FP|LR|PC|RA|RSB|RSP|SB|TLS|TP|XER|ZERO|ZR|g)$"))

; Words of the ones that start a line

[
  "DATA"
  "GLOBL"
  "TEXT"
] @keyword.directive

(function
  name: (operand
    .
    (symbol) @function))

; Literals

(string) @string

(character) @constant.character

(escape_sequence) @constant.character.escape

(immediate
  "$" @punctuation.special)

; Signs

[
  "!"
  "%"
  "&"
  "*"
  "+"
  "-"
  "->"
  "/"
  "<<"
  "="
  ">>"
  "?"
  "@"
  "@>"
  "^"
  "|"
  "~"
] @operator

[
  ","
  ":"
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
] @punctuation.bracket

; The preprocessor

[
  "#define"
  (preproc_name)
] @keyword.directive

"#include" @keyword.control.import

(system_path) @string.special.path

(preproc_include
  (string) @string.special.path)

(preproc_def
  name: (symbol) @constant)

(preproc_def
  name: (symbol) @function.macro
  parameters: (_))

(preproc_params
  (symbol) @variable.parameter)

(preproc_line
  (operand
    (symbol) @constant))

; Comments

(comment) @comment.line

(block_comment) @comment.block
