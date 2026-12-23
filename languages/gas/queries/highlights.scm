(symbol) @variable

((symbol) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

; `\name`, an argument of a macro
((symbol) @variable.parameter
  (#match? @variable.parameter "^\\\\[A-Za-z_]\\w*$"))

((symbol) @variable.builtin
  (#eq? @variable.builtin "."))

; Numbers

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "^([0-9]+\\.|0[fFdDrR][+-]?[0-9])"))

; Registers, by the names of x86, ARM, RISC-V, MIPS and PowerPC

(register) @variable.builtin

((register) @attribute
  (#match? @attribute "^%(call|dtprel|got|gottprel|gprel|half|hi|higher|highest|lo|pcrel|tls|tprel)[0-9a-z_]*$"))

((operand
  (symbol) @variable.builtin)
  (#match? @variable.builtin
    "^([er]?([abcd]x|[sd]i|[sb]p|ip)|[abcd][hl]|(si|di|sp|bp)l|r[0-9]+[bdw]?|[xyz]?mm[0-9]+|[cdefgs]s|[cd]r[0-9]+|[bdhqsvwxz][0-9]+(\\.[0-9]*[bdhqsBDHQS])?|p[0-9]+(\\.[bdhs]|/[mz])?|lr|pc|fp|sb|sl|[wx]zr|wsp|[acfs]psr(_[a-z]+)?|zero|ra|gp|tp|[at][0-9]|f[ast]?[0-9]+|vs[0-9]+|ctr|xer)$"))

((group
  (symbol) @variable.builtin)
  (#match? @variable.builtin
    "^([er]?([abcd]x|[sd]i|[sb]p|ip)|[abcd][hl]|(si|di|sp|bp)l|r[0-9]+[bdw]?|[xyz]?mm[0-9]+|[cdefgs]s|[cd]r[0-9]+|[bdhqsvwxz][0-9]+(\\.[0-9]*[bdhqsBDHQS])?|p[0-9]+(\\.[bdhs]|/[mz])?|lr|pc|fp|sb|sl|[wx]zr|wsp|[acfs]psr(_[a-z]+)?|zero|ra|gp|tp|[at][0-9]|f[ast]?[0-9]+|vs[0-9]+|ctr|xer)$"))

((immediate) @variable.builtin
  (#match? @variable.builtin
    "^\\$(zero|at|v[01]|a[0-7]|t[0-9]|s[0-8]|k[01]|gp|sp|fp|ra|f[0-9]+)$"))

((immediate
  (symbol) @variable.builtin)
  (#match? @variable.builtin "^(zero|at|v[01]|a[0-7]|t[0-9]|s[0-8]|k[01]|gp|sp|fp|ra|f[0-9]+)$"))

; mov eax, dword ptr [rbx]
((operand
  .
  (symbol) @type.builtin
  .
  (symbol) @keyword.operator)
  (#match? @type.builtin "^([bdoqtxyz]?word|byte|BYTE|[DOQTXYZ]?WORD)$")
  (#any-of? @keyword.operator "ptr" "PTR"))

; What a line does

(instruction
  name: (symbol) @keyword.operator)

(prefix) @keyword.storage.modifier

; A macro is called as an instruction is, and is written in capitals or with parentheses
((instruction
  name: (symbol) @function.macro)
  (#match? @function.macro "^([A-Z][A-Z0-9]*_[A-Z0-9_]+|\\w*[a-z]_\\w+)$"))

((instruction
  name: (symbol) @function.macro
  .
  (operand
    .
    (group
      .
      "(")
    .))
  (#match? @function.macro "^([A-Z][A-Z0-9_]+|\\w+_\\w+)$"))

((instruction
  name: (symbol) @_jump
  (operand
    .
    (symbol) @label .) .)
  (#match? @_jump "^(b|bl[a-z]|b[a-km-z][a-z.]*|cbn?z|j[a-z]+|loop[a-z]*|tbn?z)$")
  (#not-match? @label "^(r|x|w)[0-9]+$"))

((instruction
  name: (symbol) @_call
  .
  (operand
    .
    (symbol) @function))
  (#match? @_call "^(bl|blx|brasl|call|call[lqw]|jal|tail)$")
  (#not-match? @function "^(r[a-z0-9]+|x[0-9]+|w[0-9]+)$"))

(directive_name) @keyword.directive

(label
  name: _ @label)

(local_reference) @label

(assignment
  name: (symbol) @constant)

((assignment
  name: (symbol) @variable.builtin)
  (#eq? @variable.builtin "."))

((directive
  name: (directive_name) @_name
  (operand
    (symbol) @label))
  (#any-of? @_name ".comm" ".ent" ".global" ".globl" ".hidden" ".lcomm" ".local" ".protected" ".size" ".type" ".weak"))

((directive
  name: (directive_name) @_name
  .
  (operand
    .
    (symbol) @constant))
  (#any-of? @_name ".equ" ".equiv" ".set"))

((directive
  name: (directive_name) @_name
  .
  (operand
    .
    (symbol) @namespace))
  (#any-of? @_name ".popsection" ".pushsection" ".section" ".subsection"))

((directive
  name: (directive_name) @_name
  .
  (operand
    .
    (symbol) @function.macro))
  (#any-of? @_name ".altmacro" ".macro" ".purgem"))

; .macro add a:req, b
((directive
  name: (directive_name) @_name
  .
  (operand
    .
    (symbol)
    .
    (symbol) @variable.parameter))
  (#eq? @_name ".macro"))

((directive
  name: (directive_name) @_name
  (operand)
  (operand
    .
    (symbol) @variable.parameter))
  (#eq? @_name ".macro"))

((directive
  name: (directive_name) @keyword.control.conditional)
  (#match? @keyword.control.conditional "^\\.(else|elseif|endif|if[a-z]*)$"))

((directive
  name: (directive_name) @keyword.control.repeat)
  (#any-of? @keyword.control.repeat ".endr" ".irp" ".irpc" ".rep" ".rept"))

((directive
  name: (directive_name) @keyword.control.import)
  (#any-of? @keyword.control.import ".incbin" ".include"))

; .macro add a:req
((directive
  name: (directive_name) @_name
  (operand
    ":"
    .
    (symbol) @keyword.storage.modifier))
  (#eq? @_name ".macro")
  (#any-of? @keyword.storage.modifier "req" "vararg"))

(modifier) @attribute

; .type main, %function
((directive
  name: (directive_name) @_name
  (operand
    (register) @attribute))
  (#any-of? @_name ".pushsection" ".section" ".type"))

; Literals

[
  (string)
  (character)
] @string

(character) @constant.character

(escape_sequence) @constant.character.escape

((directive
  name: (directive_name) @_name
  (operand
    (string) @string.special.path))
  (#any-of? @_name ".file" ".incbin" ".include"))

(immediate
  [
    "#"
    "$"
  ] @punctuation.special)

; Signs

[
  "!"
  "!="
  "##"
  "%"
  "&"
  "&&"
  "*"
  "+"
  "-"
  "/"
  "<"
  "<<"
  "<="
  "<>"
  "="
  "=="
  ">"
  ">="
  ">>"
  "?"
  "^"
  "|"
  "||"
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
  "{"
  "}"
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

((preproc_line
  (operand
    (symbol) @keyword.directive))
  (#eq? @keyword.directive "defined"))

; Comments

(comment) @comment.line

(block_comment) @comment.block
