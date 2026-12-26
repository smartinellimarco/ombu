[
  (arguments
    "{" @anchor)
  (array_index)
  (braced_word)
  (braced_word_simple)
  (command)
  (command_substitution)
  (expr)
  (expr_cmd)
  (namespace)
  (regexp)
  (regsub)
  (set)
  (switch
    "{" @anchor)
] @indent

[
  (comment)
  (quoted_word)
] @opaque

; a {b} \
;   c
([
  (_
    (_) @indent @extend
    .
    "\n" @_end)
  (ERROR
    [
      "\n"
      ";"
      "{"
    ] @_before
    .
    (_) @indent @extend
    .
    "\n" @_end)
]
  (#not-next-to? @indent @_end)
  (#kind-eq? @indent "command" "expr_cmd" "global" "regexp" "regsub" "set"))

([
  (_
    (_) @indent @extend
    .
    (ERROR) @_mark)
  (ERROR
    [
      "\n"
      ";"
      "{"
    ] @_before
    .
    (_) @indent @extend
    .
    (ERROR) @_mark)
]
  (#kind-eq? @indent "command" "expr_cmd" "global" "regexp" "regsub" "set"))
