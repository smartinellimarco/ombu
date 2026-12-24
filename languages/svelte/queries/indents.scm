; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (await_block)
  (each_block)
  (expression)
  (if_block)
  (key_block)
  (snippet_block)
] @indent

((element
  (start_tag
    (tag_name) @_tag)) @indent
  (#not-any-of? @_tag "area"
    "base" "basefont" "bgsound" "br" "col" "command" "embed" "frame" "hr" "image" "img" "input" "isindex"
    "keygen" "link" "meta" "nextid" "param" "source" "track" "wbr"))

; These end where they start
((element
  (start_tag
    (tag_name) @_tag) @indent)
  (#any-of? @_tag "area"
    "base" "basefont" "bgsound" "br" "col" "command" "embed" "frame" "hr" "image" "img" "input" "isindex"
    "keygen" "link" "meta" "nextid" "param" "source" "track" "wbr"))

(self_closing_tag) @indent

[
  (await_branch)
  (block_end)
  (else_clause)
  (else_if_clause)
  (end_tag)
] @outdent

(start_tag
  ">" @outdent)

(self_closing_tag
  "/>" @outdent)

(expression
  "}" @outdent)

[
  (await_branch)
  (else_clause)
  (else_if_clause)
] @indent

(comment) @opaque
