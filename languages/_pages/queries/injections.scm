((comment) @injection.content
  (#set! injection.language "comment"))

((text) @injection.content
  (#not-has-ancestor? @injection.content script_element style_element)
  (#set! injection.combined)
  (#set! injection.language "html"))

((text) @injection.content
  (#has-ancestor? @injection.content script_element)
  (#set! injection.combined "script_element")
  (#set! injection.language "javascript"))

; With no end yet, all below is in it
((ERROR
  (start_tag
    (tag_name) @_tag)
  (text) @injection.content)
  (#match? @_tag ":(java)?script$")
  (#set! injection.combined "parent")
  (#set! injection.language "javascript"))

((text) @injection.content
  (#has-ancestor? @injection.content style_element)
  (#set! injection.combined "style_element")
  (#set! injection.language "css"))

; The code of the page is one program, and each piece of it a line
(scriptlet
  .
  _ @injection.break)

; What is put in reads as a word: `<a class=<%= x %>>`, `<input <c:out value="x"/>>`
[
  (output)
  (self_closing_tag)
] @injection.word

(escape) @injection.escape
