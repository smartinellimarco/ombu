; From nvim-treesitter (Apache-2.0).

[
  (block_statement)
  (element_node)
  (element_node_void)
  (mustache_statement)
  (script_element)
  (style_element)
  (sub_expression)
] @indent

[
  (block_statement_end)
  (element_node_end)
  (end_tag)
  ")"
] @outdent

(element_node_start
  ">" @outdent)

(element_node_void
  "/>" @outdent)

(mustache_statement
  [
    "}}"
    "~}}"
  ] @outdent)

((mustache_statement
  .
  (identifier) @_else) @outdent
  (#eq? @_else "else"))

((mustache_statement
  .
  (helper_invocation
    helper: (identifier) @_else)) @outdent
  (#eq? @_else "else"))

(comment_statement) @opaque
