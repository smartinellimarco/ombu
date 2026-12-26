; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (AttlistDecl)
  (GEDecl)
  (Mixed)
  (StyleSheetPI)
  (XMLDecl)
  (children)
  (doctypedecl)
  (element)
  (elementdecl)
] @indent

[
  (CDSect)
  (Comment)
] @opaque

(ERROR
  (STag) @indent) @extend

(ETag) @outdent

(EmptyElemTag
  "/>" @outdent)

(doctypedecl
  "]" @outdent)

(children
  ")" @outdent)

(Enumeration
  ")" @outdent)

(Mixed
  ")" @outdent)

(AttlistDecl
  ">" @outdent)

(elementdecl
  ">" @outdent)

; What is left open
(ERROR
  "ATTLIST" @opener) @indent @extend

; <a
;     b="c"
(ERROR
  "<" @opener
  .
  (Name)) @indent @extend
