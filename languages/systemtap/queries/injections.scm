; From nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((embedded_tokens) @injection.content
  (#set! injection.language "c"))

; Out of the probes and functions what it holds is whole
(program
  (conditional_preprocessing
    (preprocessor_tokens) @injection.content)
  (#set! injection.language "systemtap"))

(program
  (conditional_preprocessing
    (conditional_preprocessing
      (preprocessor_tokens) @injection.content))
  (#set! injection.language "systemtap"))
