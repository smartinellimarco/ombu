; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(id) @variable

(variable_substitution) @variable

(variable_substitution
  "$" @punctuation.special)

((id) @variable.builtin
  (#any-of? @variable.builtin "argc"
    "argv" "argv0" "auto_path" "env" "errorCode" "errorInfo" "tcl_interactive" "tcl_library"
    "tcl_nonwordchars" "tcl_patchLevel" "tcl_pkgPath" "tcl_platform" "tcl_precision" "tcl_rcFileName"
    "tcl_traceCompile" "tcl_traceExec" "tcl_version" "tcl_wordchars"))

(array_index
  (simple_word) @variable.other.member)

(global
  (simple_word) @variable)

(argument
  name: (_) @variable.parameter)

(arguments
  (simple_word) @variable.parameter)

(foreach
  (arguments
    [
      (argument
        name: (_) @variable)
      (simple_word) @variable
    ]))

(handler
  (arguments
    [
      (argument
        name: (_) @variable)
      (simple_word) @variable
    ]))

(catch
  (simple_word) @variable)

(catch
  body: (simple_word) @function)

; Commands
(command
  name: (simple_word) @function)

(command
  name: (simple_word) @operator
  (#match? @operator "^[^A-Za-z0-9_]+$"))

((command
  name: (simple_word) @function.builtin)
  (#any-of? @function.builtin "after"
    "append" "apply" "array" "bgerror" "binary" "cd" "chan" "clock" "close" "concat" "coroutine" "dict"
    "encoding" "eof" "eval" "exec" "exit" "fblocked" "fconfigure" "fcopy" "file" "fileevent" "flush"
    "format" "gets" "glob" "history" "incr" "info" "interp" "join" "lappend" "lassign" "ledit" "lindex"
    "linsert" "list" "llength" "load" "lpop" "lrange" "lremove" "lrepeat" "lreplace" "lreverse" "lsearch"
    "lseq" "lset" "lsort" "memory" "next" "open" "pid" "puts" "pwd" "read" "refchan" "rename" "scan" "seek"
    "self" "socket" "split" "string" "subst" "tell" "thread" "time" "timerate" "trace" "unload" "unset"
    "update" "uplevel" "vwait" "zipfs" "zlib"))

((command
  name: (simple_word) @keyword)
  (#any-of? @keyword "global" "upvar" "variable"))

((command
  name: (simple_word) @keyword.control.repeat)
  (#any-of? @keyword.control.repeat "break" "continue"))

((command
  name: (simple_word) @keyword.control.return)
  (#any-of? @keyword.control.return "return" "tailcall" "yield" "yieldto"))

((command
  name: (simple_word) @keyword.control.exception)
  (#any-of? @keyword.control.exception "error" "throw"))

((command
  name: (simple_word) @keyword.control.import)
  (#any-of? @keyword.control.import "package" "source"))

((command
  name: (simple_word) @_name
  arguments: (word_list
    .
    (simple_word) @variable))
  (#any-of? @_name "append" "incr" "lappend" "lassign" "lset" "unset" "variable"))

((simple_word) @variable.parameter
  (#has-parent? @variable.parameter "ERROR" "regexp" "regsub" "switch" "word_list")
  (#match? @variable.parameter "^-[A-Za-z]"))

[
  "expr"
  "regexp"
  "regsub"
] @function.builtin

(procedure
  name: (_) @function)

(function_call
  name: (simple_word) @function.builtin)

; if {$done} return
([
  (elseif
    consequence: (simple_word) @keyword.control.repeat)
  (else
    consequence: (simple_word) @keyword.control.repeat)
  (foreach
    body: (simple_word) @keyword.control.repeat)
  (if
    consequence: (simple_word) @keyword.control.repeat)
]
  (#any-of? @keyword.control.repeat "break" "continue"))

([
  (elseif
    consequence: (simple_word) @keyword.control.return)
  (else
    consequence: (simple_word) @keyword.control.return)
  (if
    consequence: (simple_word) @keyword.control.return)
]
  (#eq? @keyword.control.return "return"))

(namespace
  (word_list
    .
    (simple_word) @keyword.storage.type))

((namespace
  (word_list
    .
    (simple_word) @_what
    .
    (simple_word) @namespace))
  (#eq? @_what "eval"))

; Literals
[
  (braced_word_simple)
  (quoted_word)
] @string

(switch_arm
  pattern: (simple_word) @string)

((switch_arm
  pattern: (simple_word) @keyword.control.conditional)
  (#eq? @keyword.control.conditional "default"))

((switch_arm
  body: (simple_word) @operator)
  (#eq? @operator "-"))

(command_substitution) @none

(escaped_character) @constant.character.escape

(number) @constant.numeric

((simple_word) @constant.numeric
  (#match? @constant.numeric "^[+-]?([0-9]+([.][0-9]*)?([eE][+-]?[0-9]+)?|0[xX][0-9a-fA-F]+|0[bB][01]+|0[oO][0-7]+)$"
))

((simple_word) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "false" "no" "off" "on" "true" "yes"))

(comment) @comment.line

((source_file
  .
  (comment) @keyword.directive)
  (#match? @keyword.directive "^#!"))

; Keywords
"proc" @keyword.function

"namespace" @keyword.storage.type

[
  "global"
  "set"
] @keyword

[
  "else"
  "elseif"
  "if"
  "switch"
  "then"
] @keyword.control.conditional

[
  "for"
  "foreach"
  "lmap"
  "while"
] @keyword.control.repeat

[
  "catch"
  "finally"
  "on"
  "trap"
  "try"
] @keyword.control.exception

((handler
  code: (simple_word) @keyword.control.exception)
  (#any-of? @keyword.control.exception "break" "continue" "error" "ok" "return"))

[
  "eq"
  "ge"
  "gt"
  "in"
  "le"
  "lt"
  "ne"
  "ni"
] @keyword.operator

; Signs
[
  "!"
  "!="
  "%"
  "&"
  "&&"
  "*"
  "**"
  "+"
  "-"
  "/"
  "<"
  "<<"
  "<="
  "=="
  ">"
  ">="
  ">>"
  "^"
  "|"
  "||"
  "~"
] @operator

(ternary_expr
  [
    "?"
    ":"
  ] @operator)

(unpack) @operator

[
  ","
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

(variable_substitution
  [
    "{"
    "}"
  ] @punctuation.special)
