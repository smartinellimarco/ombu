; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((annot_atom
  doc: (static_string
    [
      (chunk_literal_multi)
      (chunk_literal_single)
    ] @injection.content))
  (#set! injection.language "markdown")
  (#set! injection.combined "parent")
  (#set! injection.include-children))
