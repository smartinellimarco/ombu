[
  (array_type)
  (block)
  (command)
  (data)
  (elements)
  (else)
  (expression)
  (function)
  (function_type)
  (global)
  (handler)
  (if)
  (import)
  (loop)
  (memory)
  (module)
  (recursive_types)
  (struct_type)
  (subtype)
  (table)
  (then)
  (try)
  (type_definition)
] @indent

[
  ")"
  "end"
] @outdent

(if
  "else" @outdent)

(try
  [
    "catch"
    "catch_all"
    "delegate"
  ] @outdent)

; What is left open
(ERROR
  [
    "block"
    "func"
    "if"
    "loop"
    "module"
    "try"
  ] @opener) @indent @extend

(ERROR
  [
    "else"
    "then"
  ] @indent @extend)

(comment_block) @opaque
