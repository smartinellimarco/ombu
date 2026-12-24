; The file is of C or C++
((document
  (host) @injection.content)
  (#set! injection.combined)
  (#set! injection.language "cpp"))

((action
  (host) @injection.content)
  (#set! injection.include-children)
  (#set! injection.language "cpp"))

; or of what the name of the command says
((document
  (command
    (language) @injection.language)
  (host) @injection.content)
  (#set! injection.combined))

((document
  (command
    (language) @injection.language)
  (block
    (rule
      (action
        (host) @injection.content))))
  (#set! injection.include-children))

((comment) @injection.content
  (#set! injection.language "comment"))
