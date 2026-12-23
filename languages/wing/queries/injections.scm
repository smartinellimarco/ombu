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
      [
        (non_interpolated_string) @injection.content
        (string) @injection.content
      ])))
  (#eq? @_object "regex")
  (#eq? @_method "compile")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))
