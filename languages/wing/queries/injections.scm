; From nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((doc
  content: (doc_content) @injection.content)
  (#set! injection.language "markdown")
  (#set! injection.combined "lines"))

((call
  caller: (reference
    (nested_identifier
      object: (reference
        (reference_identifier) @_object)
      property: (member_identifier) @_method))
  args: (argument_list
    .
    (positional_argument
      (string) @injection.content)))
  (#eq? @_object "regex")
  (#eq? @_method "compile")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))

((call
  caller: (reference
    (nested_identifier
      object: (reference
        (reference_identifier) @_object)
      property: (member_identifier) @_method))
  args: (argument_list
    .
    (positional_argument
      (non_interpolated_string) @injection.content)))
  (#eq? @_object "regex")
  (#eq? @_method "compile")
  (#offset! @injection.content 0 2 0 -1)
  (#set! injection.language "regex"))

; `\\` is a `\` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))

; What is put in reads as a word
(template_substitution) @injection.word
