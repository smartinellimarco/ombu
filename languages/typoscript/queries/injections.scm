; From nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

; plugin.tx_store._CSS_DEFAULT_STYLE (
((multiline_assignment
  name: (path) @_name
  value: (value
    (text) @injection.content))
  (#match? @_name "_CSS_DEFAULT_STYLE$|^cssInline[.]|[.]cssInline[.]")
  (#set! injection.combined "parent")
  (#set! injection.language "css"))
