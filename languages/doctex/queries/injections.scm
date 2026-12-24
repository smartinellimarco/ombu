; All that documents is one text, and all of the code is another
((documentation) @injection.content
  (#set! injection.language "latex")
  (#set! injection.include-unnamed-children)
  (#set! injection.combined))

((code) @injection.content
  (#set! injection.language "latex")
  (#set! injection.combined))

((guarded
  (code) @injection.content)
  (#set! injection.language "latex")
  (#set! injection.combined "guarded"))

([
  (comment)
  (remark)
] @injection.content
  (#set! injection.language "comment"))
