; From Helix (MPL-2.0).

(property_identifier) @variable.other.member

(value_content) @string

; Moves, and what is said of them
((property
  name: (property_identifier) @keyword)
  (#any-of? @keyword "B" "W"))

((property
  name: (property_identifier) @_name
  value: (property_value
    (value_content) @constant))
  (#any-of? @_name "AB" "AE" "AW" "B" "W"))

((property
  name: (property_identifier) @_name
  value: (property_value
    (value_content) @comment.block))
  (#any-of? @_name "C" "GC"))

((property
  name: (property_identifier) @_name
  value: (property_value
    (value_content) @constant.numeric))
  (#any-of? @_name "FF" "GM" "HA" "KM" "SZ" "TM"))

";" @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
] @punctuation.bracket
