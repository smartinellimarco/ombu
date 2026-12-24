((front_matter) @injection.content
  (#set! injection.language "yaml"))

((comment_text) @injection.content
  (#set! injection.language "comment"))

((template_content) @injection.content
  (#set! injection.combined)
  (#set! injection.language "html"))

((style_statement
  (style_content) @injection.content)
  (#set! injection.combined "parent")
  (#set! injection.language "css"))

((stylesheet_statement
  (style_content) @injection.content)
  (#set! injection.language "css"))

((js_content) @injection.content
  (#set! injection.language "javascript"))

((json_content) @injection.content
  (#set! injection.language "json"))

((highlight_statement
  language: (language) @injection.language
  (code) @injection.content)
  (#set! injection.combined "parent"))

((doc_example
  (code) @injection.content)
  (#set! injection.language "liquid"))

; What is put in reads as a word: `<a class={{ x }}>`
(output) @injection.word
