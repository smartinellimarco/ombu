; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (script_element)
  (style_element)
] @indent

((element
  (start_tag
    (tag_name) @_tag)) @indent
  (#not-any-of? @_tag
    "area" "base" "basefont" "bgsound" "br" "col" "command" "embed" "frame" "hr" "image" "img" "input"
    "keygen" "link" "meta" "param" "source" "track" "wbr"))

; These end where they start
((element
  (start_tag
    (tag_name) @_tag) @indent)
  (#any-of? @_tag
    "area" "base" "basefont" "bgsound" "br" "col" "command" "embed" "frame" "hr" "image" "img" "input"
    "keygen" "link" "meta" "param" "source" "track" "wbr"))

(self_closing_tag) @indent

(end_tag) @outdent

(start_tag
  ">" @outdent)

(self_closing_tag
  "/>" @outdent)
