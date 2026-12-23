; From Helix (MPL-2.0).

[
  (asy_environment)
  (asydef_environment)
  (brack_group)
  (comment_environment)
  (curly_group)
  (curly_group_key_value)
  (displayed_equation)
  (listing_environment)
  (luacode_environment)
  (math_environment)
  (minted_environment)
  (pycode_environment)
  (sageblock_environment)
  (sagesilent_environment)
  (verbatim_environment)
] @indent

; What is in the document starts at the margin
((generic_environment
  (begin
    name: (_
      (_) @_name))) @indent
  (#not-eq? @_name "document"))

[
  "]"
  "}"
] @outdent

[
  (comment)
  (source_code)
] @opaque

"\\]" @outdent

((end
  name: (_
    (_) @_name)) @outdent
  (#not-eq? @_name "document"))

(ERROR
  (begin
    name: (_
      (_) @_name)) @indent @extend
  (#not-eq? @_name "document"))
