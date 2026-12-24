((comment) @injection.content
  (#set! injection.language "comment"))

; name.matches("^a+$"), matches(name, "^a+$")
([
  (member_call_expression
    function: (identifier) @_name
    arguments: (arguments
      .
      (string_literal
        [
          (double_quote_string_literal)
          (single_quoted_string_literal)
        ] @injection.content)))
  (call_expression
    function: (identifier) @_name
    arguments: (arguments
      (_)
      .
      (string_literal
        [
          (double_quote_string_literal)
          (single_quoted_string_literal)
        ] @injection.content)))
]
  (#eq? @_name "matches")
  (#match? @injection.content "^[^rR]")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))

([
  (member_call_expression
    function: (identifier) @_name
    arguments: (arguments
      .
      (string_literal
        [
          (double_quote_string_literal)
          (single_quoted_string_literal)
        ] @injection.content)))
  (call_expression
    function: (identifier) @_name
    arguments: (arguments
      (_)
      .
      (string_literal
        [
          (double_quote_string_literal)
          (single_quoted_string_literal)
        ] @injection.content)))
]
  (#eq? @_name "matches")
  (#match? @injection.content "^[rR]")
  (#offset! @injection.content 0 2 0 -1)
  (#set! injection.language "regex"))

; `\\` is a `\` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))
