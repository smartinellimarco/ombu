((comment) @injection.content
  (#set! injection.language "comment"))

((raw_statement
  name: (tag_name) @_name
  body: (raw_text) @injection.content)
  (#eq? @_name "comment")
  (#set! injection.language "comment"))

((text) @injection.content
  (#set! injection.combined)
  (#set! injection.language "html")
  (#set! injection.written))

((raw_statement
  name: (tag_name) @_name
  body: (raw_text) @injection.content)
  (#not-eq? @_name "comment")
  (#set! injection.combined)
  (#set! injection.language "html")
  (#set! injection.written))

((regex) @injection.content
  (#offset! @injection.content 0 2 0 -1)
  (#set! injection.language "regex"))

; What is put in reads as a word: `<a class={{ x }}>`
(output) @injection.word

; And so does a tag that writes something: `<button {% attrs %}>`
((tag
  name: (tag_name) @_name) @injection.word
  (#not-any-of? @_name
    "break" "continue" "debug" "deprecated" "do" "extends" "flush" "form_theme" "from" "import" "load" "partial" "props"
    "regroup" "resetcycle" "types" "use"))
