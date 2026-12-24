; inherits: python
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((constraint) @injection.content
  (#set! injection.language "regex"))

; wildcard_constraints: sample="\d+"
((directive
  name: "wildcard_constraints"
  arguments: (directive_arguments
    (keyword_argument
      value: (string
        (string_content) @injection.content))))
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

; What the shell runs, in a directive and in the code of a `run`
((directive
  name: "shell"
  arguments: (directive_arguments
    [
      (string
        (string_content) @injection.content)
      (concatenated_string
        (string
          (string_content) @injection.content))
    ]))
  (#set! injection.language "bash")
  (#set! injection.combined "concatenated_string"))

((call
  function: (identifier) @_name
  arguments: (argument_list
    .
    [
      (string
        (string_content) @injection.content)
      (concatenated_string
        (string
          (string_content) @injection.content))
    ]))
  (#eq? @_name "shell")
  (#set! injection.language "bash")
  (#set! injection.combined "concatenated_string"))

; `{input}` is a word of the command it is in
[
  (interpolation)
  (wildcard)
] @injection.word
