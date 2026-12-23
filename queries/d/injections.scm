; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((call_expression
  (identifier) @_function
  (named_arguments
    .
    (named_argument
      (expression
        (string_literal
          (raw_string) @injection.content)))))
  (#any-of? @_function "ctRegex" "regex")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))
