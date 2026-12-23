; From nvim-treesitter (Apache-2.0).

((doctest_block) @injection.content
  (#set! injection.language "python")
  (#set! injection.include-children))

; The text a directive has inside. It goes from the start of its line, for all of them to have the same indent
((directive
  name: (type) @_type
  body: (body
    (content) @injection.content))
  (#any-of? @_type "admonition"
    "attention" "caution" "compound" "container" "danger" "epigraph" "error" "figure" "footer" "header"
    "highlights" "hint" "important" "line-block" "note" "parsed-literal" "pull-quote" "seealso" "sidebar"
    "table" "tip" "topic" "warning")
  (#offset! @injection.content 0 -99 0 0)
  (#set! injection.language "rst")
  (#set! injection.include-children))

((directive
  name: (type) @_type
  body: (body
    (arguments) @injection.content))
  (#any-of? @_type "admonition"
    "attention" "caution" "danger" "error" "hint" "important" "note" "replace" "rubric" "seealso" "sidebar"
    "tip" "topic" "warning")
  (#set! injection.language "rst")
  (#set! injection.include-children))

; .. code-block:: language
((directive
  name: (type) @_type
  body: (body
    (arguments) @injection.language
    (content) @injection.content))
  (#any-of? @_type "code" "code-block" "raw" "sourcecode")
  (#set! injection.include-children))

((directive
  name: (type) @_type
  body: (body
    (content) @injection.content))
  (#eq? @_type "math")
  (#set! injection.language "latex")
  (#set! injection.include-children))

((directive
  name: (type) @_type
  body: (body
    (content) @injection.content))
  (#eq? @_type "csv-table")
  (#set! injection.language "csv")
  (#set! injection.include-children))

((interpreted_text
  (role) @_role
  "interpreted_text" @injection.content)
  (#eq? @_role ":math:")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "latex"))

((interpreted_text
  "interpreted_text" @injection.content
  (role) @_role)
  (#eq? @_role ":math:")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "latex"))

((comment) @injection.content
  (#set! injection.language "comment")
  (#set! injection.include-children))
