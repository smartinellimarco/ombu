((comment) @injection.content
  (#set! injection.language "comment"))

((js) @injection.content
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "javascript"))

((regexp_pattern) @injection.content
  (#set! injection.language "regex"))

; <<#MARKDOWN and <<~HTML say what they have
((here_document
  (heredoc_name) @injection.language
  (heredoc_content) @injection.content)
  (#not-match? @injection.language "^\\s*(.|HELP)$")
  (#set! injection.combined "parent"))
