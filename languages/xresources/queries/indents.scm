(resource) @indent

; A value goes on after a `\`
((resource_value) @extend
  (#match? @extend "\\\\\\s*$"))

(preprocessor_comment) @opaque
