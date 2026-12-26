; inherits: _vim

[
  (block)
  (class_definition)
  (enum_definition)
  (interface_definition)
] @indent @extend

[
  "endclass"
  "enddef"
  "endenum"
  "endinterface"
] @outdent

[
  (block
    "}")
  (class_definition
    "endclass")
  (enum_definition
    "endenum")
  (function_definition
    "enddef")
  (interface_definition
    "endinterface")
] @extend.prevent-once

; A statement goes on below an operator, and before one: https://vimhelp.org/vim9.txt.html#vim9-line-continuation
[
  (assignment)
  (autocmd_statement)
  (command)
  (command_statement)
  (dictionary_entry)
  (expression_statement)
  (lambda_expression)
  (type_definition)
  (variable_declaration)
] @indent

; What is over a body goes two levels in, with what closes it:
; def F(
;         a: number,
;         ): number
;     return a
(function_definition
  parameters: (parameters) @indent.twice)

(function_definition
  parameters: (parameters
    "(" @opener))

(if_statement
  "if"
  .
  (_) @indent.twice)

(if_statement
  "if"
  .
  (_
    [
      "("
      "["
      "{"
    ] @opener))

(elseif_clause
  "elseif"
  .
  (_) @indent.twice)

(elseif_clause
  "elseif"
  .
  (_
    [
      "("
      "["
      "{"
    ] @opener))

(while_loop
  "while"
  .
  (_) @indent.twice)

(while_loop
  "while"
  .
  (_
    [
      "("
      "["
      "{"
    ] @opener))

(for_loop
  "for" @anchor
  "in"
  .
  (_) @indent.twice)

(for_loop
  "in"
  .
  (_
    [
      "("
      "["
      "{"
    ] @opener))

(for_loop
  "for" @anchor
  "in" @indent.twice)

; What is left open
(ERROR
  [
    "!="
    "!=#"
    "!=?"
    "!~"
    "!~#"
    "!~?"
    "%"
    "&&"
    "*"
    "*="
    "+"
    "+="
    "-"
    "-="
    "->"
    ".."
    "..="
    "/"
    "/="
    ":"
    "<"
    "<#"
    "<<"
    "<="
    "<=#"
    "<=?"
    "<?"
    "="
    "=="
    "==#"
    "==?"
    "=>"
    "=~"
    "=~#"
    "=~?"
    ">"
    ">#"
    ">="
    ">=#"
    ">=?"
    ">>"
    ">?"
    "?"
    "??"
    "is"
    "is#"
    "is?"
    "isnot"
    "isnot#"
    "isnot?"
    "||"
  ] @indent @extend .)

; a = b
;   + c +
;   d
(_
  [
    (assignment)
    (command)
    (expression_statement)
    (variable_declaration)
  ] @anchor
  .
  (ERROR
    .
    [
      "!="
      "!=#"
      "!=?"
      "!~"
      "!~#"
      "!~?"
      "%"
      "&&"
      "*"
      "*="
      "+"
      "+="
      "-"
      "-="
      "->"
      ".."
      "..="
      "/"
      "/="
      ":"
      "<"
      "<#"
      "<<"
      "<="
      "<=#"
      "<=?"
      "<?"
      "="
      "=="
      "==#"
      "==?"
      "=>"
      "=~"
      "=~#"
      "=~?"
      ">"
      ">#"
      ">="
      ">=#"
      ">=?"
      ">>"
      ">?"
      "?"
      "??"
      "is"
      "is#"
      "is?"
      "isnot"
      "isnot#"
      "isnot?"
      "||"
    ] @indent @extend .))

; if a
;     && b ||
;     c
(_
  [
    "elseif"
    "if"
    "in"
    "while"
  ] @anchor
  .
  (_)
  .
  (ERROR
    .
    [
      "!="
      "!=#"
      "!=?"
      "!~"
      "!~#"
      "!~?"
      "%"
      "&&"
      "*"
      "*="
      "+"
      "+="
      "-"
      "-="
      "->"
      ".."
      "..="
      "/"
      "/="
      ":"
      "<"
      "<#"
      "<<"
      "<="
      "<=#"
      "<=?"
      "<?"
      "="
      "=="
      "==#"
      "==?"
      "=>"
      "=~"
      "=~#"
      "=~?"
      ">"
      ">#"
      ">="
      ">=#"
      ">=?"
      ">>"
      ">?"
      "?"
      "??"
      "is"
      "is#"
      "is?"
      "isnot"
      "isnot#"
      "isnot?"
      "||"
    ] @indent.twice @extend .))

(ERROR
  [
    "elseif"
    "for"
    "if"
    "while"
  ] @opener) @indent.twice @extend
