; From Helix (MPL-2.0).

(field_name) @variable.other.member

(field_value) @string

((field
  (field_name) @_name
  (field_value) @markup.heading)
  (#any-of? @_name "Package" "Source"))

((field
  (field_name) @_name
  (field_value) @markup.link.url)
  (#match? @_name "^(Homepage|Vcs-.*)$"))

":" @punctuation.delimiter

(comment) @comment.line
