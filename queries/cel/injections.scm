((comment) @injection.content
  (#set! injection.language "comment"))

; name.matches("^a+$")
((member_call_expression
  function: (identifier) @_name
  arguments: (arguments
    .
    (string_literal
      quoted: [
        (double_quote_string_literal)
        (single_quoted_string_literal)
      ] @injection.content)))
  (#eq? @_name "matches")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))
