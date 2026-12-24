; inherits: java

; name matches "a.*"
([
  (binary_expression
    operator: "matches"
    right: (string_literal
      (string_fragment) @injection.content))
  (restriction
    operator: "matches"
    right: (string_literal
      (string_fragment) @injection.content))
]
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

([
  (binary_expression
    operator: (negated_operator) @_operator
    right: (string_literal
      (string_fragment) @injection.content))
  (restriction
    operator: (negated_operator) @_operator
    right: (string_literal
      (string_fragment) @injection.content))
]
  (#match? @_operator "matches")
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))
