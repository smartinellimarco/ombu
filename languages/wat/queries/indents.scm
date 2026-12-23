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

(comment_block) @opaque
