((comment) @injection.content
  (#set! injection.language "comment"))

((text) @injection.content
  (#set! injection.combined)
  (#set! injection.language "html")
  (#set! injection.written))

; All the code is one program, and each piece of it a line
([
  (directive
    (expression_value) @injection.content)
  (end_block
    (expression_value) @injection.content)
  (start_block
    (expression_value) @injection.content)
  (start_subblock
    (expression_value) @injection.content)
]
  (#set! injection.combined)
  (#set! injection.include-unnamed-children)
  (#set! injection.language "elixir"))

(_
  [
    "<%"
    "<%/"
    "<%="
    "<%|"
  ] @injection.break)

; A clause has nothing when what follows it is text
((start_subblock
  (expression_value) @_clause
  "%>" @injection.word)
  (#match? @_clause "->\\s*$"))

; `<%% a %>` is of the template that this one makes
((quoted_value) @injection.content
  (#set! injection.combined)
  (#set! injection.language "elixir"))

(quoted_directive
  [
    "<%%"
    "<%%="
  ] @injection.break)

; What is put in reads as a word: `<a class=<%= x %>>`
[
  (directive
    "<%=")
  (quoted_directive
    "<%%=")
] @injection.word
