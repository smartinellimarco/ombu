; inherits: _scheme
((list
  .
  (symbol) @_head @anchor) @align
  (#match? @_head "^(struct|class\\*?|match\\*?(-[a-z]+)?|for\\*?(/[a-z]+)?|module[+*]?|let/[ce]c|begin0|define/[a-z]+|with-handlers)\\s*$"
)
  (#offset! @anchor 0 1 0 1))

; What is left open
((ERROR
  "(" @opener
  .
  (symbol) @_head @anchor) @align @extend
  (#match? @_head "^(struct|class\\*?|match\\*?(-[a-z]+)?|for\\*?(/[a-z]+)?|module[+*]?|let/[ce]c|begin0|define/[a-z]+|with-handlers)\\s*$"
)
  (#offset! @anchor 0 1 0 1))
