; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((annot_atom
  doc: (static_string
    (_
      (_) @injection.content)))
  (#set! injection.language "markdown")
  (#set! injection.combined))
