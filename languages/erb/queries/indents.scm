; `<% end %>` and `<% else %>` go where what they close was opened
((directive
  .
  _ @outdent
  .
  (code) @_code)
  (#match? @_code "^\\s*([])}]|(else|elsif|end|ensure|in|rescue|when)\\b)"))
