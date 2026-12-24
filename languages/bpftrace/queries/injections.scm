; From nvim-treesitter (Apache-2.0).

; `struct a { int b; };`, whose `;` can be left out
((preamble
  [
    (c_struct)
    (c_union)
    (c_enum)
    ";"
  ] @injection.content)
  (#set! injection.language "c")
  (#set! injection.combined "parent")
  (#set! injection.include-children))

([
    (c_preproc)
    (c_preproc_block)
  ] @injection.content
  (#set! injection.language "c"))

([
    (line_comment)
    (block_comment)
  ] @injection.content
  (#set! injection.language "comment"))
