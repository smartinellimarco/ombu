; From Helix (MPL-2.0).

([
  (multi_line_comment)
  (single_line_comment)
] @injection.content
  (#set! injection.language "comment"))

; @pattern("^a+$")
((decorator
  name: (_) @_name
  (decorator_arguments
    (expression_list
      .
      (quoted_string_literal
        (quoted_string_fragment) @injection.content))))
  (#eq? @_name "pattern")
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

; @doc("""markdown""")
((decorator
  name: (_) @_name
  (decorator_arguments
    (expression_list
      .
      (triple_quoted_string_literal
        (triple_quoted_string_fragment) @injection.content))))
  (#eq? @_name "doc")
  (#set! injection.language "markdown")
  (#set! injection.combined "parent"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))
