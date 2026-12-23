; From Helix (MPL-2.0).

[
  (attach_tag)
  (await_block)
  (await_branch)
  (block_end)
  (const_tag)
  (debug_tag)
  (doctype)
  (each_block)
  (else_clause)
  (else_if_clause)
  (erroneous_end_tag)
  (expression "{")
  (html_tag)
  (if_block)
  (key_block)
  (malformed_block)
  (orphan_branch)
  (render_tag)
  (shorthand_attribute)
  (snippet_block)
] @rainbow.scope

((element) @rainbow.scope
  (#set! rainbow.include-children))

[
  "("
  ")"
  "<"
  "<!"
  "</"
  ">"
  "/>"
  "{"
  "}"
  (block_close)
  (block_open)
] @rainbow.bracket
