; The text by lines, with neither their stars nor the tags inside of it
((description
  [
    (text) @injection.content
    (inline_tag)
  ])
  (#set! injection.combined "parent")
  (#set! injection.language "markdown.inline"))

((code_block
  (language) @injection.language
  (code) @injection.content)
  (#set! injection.combined "parent"))

((tag
  (tag_name)
  (code) @injection.content)
  (#set! injection.combined "parent")
  (#set! injection.language "tsx"))

((tag
  .
  "@"
  (code) @injection.content)
  (#set! injection.combined "parent")
  (#set! injection.language "typescript"))

; {@link a} is a word of its text
(inline_tag) @injection.word
