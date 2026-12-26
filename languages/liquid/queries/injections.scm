((front_matter) @injection.content
  (#set! injection.language "yaml"))

((comment_text) @injection.content
  (#set! injection.language "comment"))

((template_content) @injection.content
  (#set! injection.combined)
  (#set! injection.language "html")
  (#set! injection.written))

((ERROR
  "style" @_before
  [
    (style_content)
    (template_content)
  ] @injection.content)
  (#set! injection.combined "parent")
  (#set! injection.language "css"))

((style_statement
  (style_content) @injection.content)
  (#set! injection.combined "parent")
  (#set! injection.language "css"))

; With no end yet, what its body is says its tag
([
  (ERROR
    "stylesheet" @_before
    .
    [
      "%}"
      "-%}"
    ] @_end
    .
    (_) @injection.content)
  (stylesheet_statement
    (style_content) @injection.content)
]
  (#set! injection.language "css"))

([
  (ERROR
    "javascript" @_before
    .
    [
      "%}"
      "-%}"
    ] @_end
    .
    (_) @injection.content)
  (javascript_statement
    (js_content) @injection.content)
]
  (#set! injection.language "javascript"))

([
  (ERROR
    "schema" @_before
    .
    [
      "%}"
      "-%}"
    ] @_end
    .
    (_) @injection.content)
  (schema_statement
    (json_content) @injection.content)
]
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
