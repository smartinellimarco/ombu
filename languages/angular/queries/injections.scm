; inherits: html

((regular_expression_pattern) @injection.content
  (#set! injection.language "regex"))

; What is put in reads as a word
(interpolation) @injection.word
