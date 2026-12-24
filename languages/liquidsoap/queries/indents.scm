; From nvim-treesitter (Apache-2.0).

[
  (app)
  (arglist)
  (assoc)
  (block)
  (coerce)
  (def)
  (encoder)
  (for)
  (if)
  (list)
  (list_pattern)
  (meth_pattern)
  (method_app)
  (parens)
  (record)
  (simple_fun)
  (try)
  (tuple)
  (tuple_pattern)
  (type)
  (while)
] @indent

[
  ")"
  "]"
  "block_end"
  "catch"
  "def_end"
  "do"
  "else"
  "elsif"
  "end"
  "finally"
  "for_end"
  "if_end"
  "then"
  "try_end"
  "while_end"
  "}"
] @outdent

[
  "%else"
  "%endif"
  "%ifdef"
  "%ifencoder"
  "%ifndef"
  "%ifnencoder"
  "%ifversion"
] @margin

[
  (comment)
  (string)
] @opaque

; What hangs from its sign
(binding
  "=" @anchor
  .
  (comment)*
  .
  (definition) @indent)

(let
  "=" @anchor
  .
  (comment)*
  .
  (definition) @indent)

(anonymous_function
  "->" @anchor
  .
  (comment)*
  .
  (_) @indent)

(named_arg
  "=" @anchor
  value: (_) @indent)

(record_entry
  "=" @anchor
  value: (_) @indent)

; What is left open
(ERROR
  [
    "begin"
    "def"
    "for"
    "if"
    "try"
    "while"
  ] @opener) @indent @extend

(ERROR
  [
    "->"
    "="
  ] @indent @extend)
