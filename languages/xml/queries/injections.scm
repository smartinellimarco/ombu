; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((Comment) @injection.content
  (#set! injection.language "comment"))

; The style and the scripts of an SVG
((element
  (STag
    (Name) @_tag)
  (content
    (CDSect
        (CData) @injection.content)))
  (#eq? @_tag "style")
  (#set! injection.language "css"))

((element
  (STag
    (Name) @_tag)
  (content
    (CharData) @injection.content))
  (#eq? @_tag "style")
  (#set! injection.language "css"))

((element
  (STag
    (Name) @_tag)
  (content
    (CDSect
      (CData) @injection.content)))
  (#eq? @_tag "script")
  (#set! injection.language "javascript"))

((element
  (STag
    (Name) @_tag)
  (content
    (CharData) @injection.content))
  (#eq? @_tag "script")
  (#set! injection.language "javascript"))

((Attribute
  (Name) @_name
  (AttValue) @injection.content)
  (#eq? @_name "style")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "css"))

; A block of a template is one more element: what it holds goes one level in
((document)
  (#set! injection.block "element"))
