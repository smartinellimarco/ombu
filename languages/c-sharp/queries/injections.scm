; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (comment)
  (documentation_comment)
] @injection.content
  (#set! injection.language "comment"))

((documentation_comment) @injection.content
  (#match? @injection.content "^///")
  (#offset! @injection.content 0 3 0 0)
  (#set! injection.language "xml")
  (#set! injection.combined "lines"))

; What a `#else` leaves out of the tree
((preproc_else) @injection.content
  (#offset! @injection.content 1 0 0 0)
  (#set! injection.language "c-sharp"))

((invocation_expression
  function: (member_access_expression
    expression: (identifier) @_class)
  arguments: (argument_list
    (argument)
    .
    (argument
      [
        (string_literal
          (string_literal_content) @injection.content)
        (verbatim_string_literal
          (string_literal_content) @injection.content)
      ])))
  (#eq? @_class "Regex")
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

((object_creation_expression
  type: (identifier) @_class
  arguments: (argument_list
    .
    (argument
      [
        (string_literal
          (string_literal_content) @injection.content)
        (verbatim_string_literal
          (string_literal_content) @injection.content)
      ])))
  (#eq? @_class "Regex")
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

; `\"` and `""` are a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^(\\\\[^a-zA-Z0-9\n]|\"\")"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))

; What is put in reads as a word
(interpolation) @injection.word
