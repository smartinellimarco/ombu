; A `%>` goes under its `<%`, out of a block that stays open
((directive
  (code) @_code
  .
  _ @outdent)
  (#match? @_code "\\{[^{}]*$"))

; `<% } %>` and `<% } else { %>` go where what they close was opened
((directive
  .
  _ @outdent
  .
  (code) @_code)
  (#match? @_code "^\\s*[])}]"))
