; The tags and the language go before what they are of, in its own column
(feature
  (feature_header
    (feature_line) @anchor)) @indent @extend

(rule
  (rule_header
    (rule_line) @anchor)) @indent @extend

[
  (background)
  (examples)
  (scenario)
] @indent @extend

; What a step takes
[
  (and_step)
  (asterisk_step)
  (but_step)
  (given_step)
  (then_step)
  (when_step)
] @indent

; What is left open
(ERROR
  (examples_line) @indent @extend)

(doc_string_content) @opaque
