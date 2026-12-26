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

((start_tag) @indent @extend
  (#not-match? @extend ">\\s*$"))

[
  (await_branch)
  (block_end)
  (else_clause)
  (else_if_clause)
  (end_tag)
] @outdent

(self_closing_tag
  "/>" @outdent)

(expression
  "}" @outdent)

; What is left open
; An element with no `</a>` goes on, and in an error it is only its start
((element
  (start_tag
    (tag_name) @_tag)
  .) @extend
  (#not-any-of? @_tag "area"
    "base" "basefont" "bgsound" "br" "col" "command" "embed" "frame" "hr" "image" "img" "input" "isindex"
    "keygen" "link" "meta" "nextid" "param" "source" "track" "wbr"))

((element
  (start_tag)
  (_) @_last
  .) @extend
  (#not-kind-eq? @_last "end_tag"))

(ERROR
  [
    "<"
    (start_tag)
  ] @opener) @indent @extend

(comment) @opaque

; A block with no `{/if}` too
([
  (await_block
    (_) @_last .)
  (each_block
    (_) @_last .)
  (if_block
    (_) @_last .)
  (key_block
    (_) @_last .)
  (snippet_block
    (_) @_last .)
] @extend
  (#not-kind-eq? @_last "block_end"))
