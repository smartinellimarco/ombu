; From nvim-treesitter (Apache-2.0).

[
  (component)
  (self_closing_component)
  (self_closing_slot)
  (self_closing_tag)
  (slot)
  (tag)
] @indent

[
  "/>"
  (end_component)
  (end_slot)
  (end_tag)
] @outdent

(comment) @opaque

[
  (start_component)
  (start_slot)
  (start_tag)
] @indent

[
  (start_component
    ">" @outdent)
  (start_slot
    ">" @outdent)
  (start_tag
    ">" @outdent)
]
