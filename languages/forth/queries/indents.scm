; From nvim-treesitter (Apache-2.0).

(word_definition) @indent

(end_definition) @outdent

; What is left open
(ERROR
  (start_definition) @opener) @indent @extend

(block_comment) @opaque
