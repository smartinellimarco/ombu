; a =
;   b;
((field_definition
  property: (_) @anchor
  "=" @_sign
  [
    (comment)
    value: (_)
  ] @indent)
  (#not-same-line? @_sign @indent))
