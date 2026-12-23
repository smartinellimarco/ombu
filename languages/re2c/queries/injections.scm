; The file is of C or C++, with no sign of it when it is of another language
((document
  (host) @injection.content)
  (#set! injection.combined)
  (#set! injection.language "cpp"))

((action
  (host) @injection.content)
  (#set! injection.include-children)
  (#set! injection.language "cpp"))

((comment) @injection.content
  (#set! injection.language "comment"))
