; inherits: scheme
((list
  .
  (symbol) @_head @anchor) @align
  (#match? @_head "^(defn(/a)?|defmacro|defclass|fn|for|while|with|try|except|finally|match|[lgsd]for)\\s*$")
  (#offset! @anchor 0 1 0 1))

; What is left open
((ERROR
  "(" @opener
  .
  (symbol) @_head @anchor) @align @extend
  (#match? @_head "^(defn(/a)?|defmacro|defclass|fn|for|while|with|try|except|finally|match|[lgsd]for)\\s*$")
  (#offset! @anchor 0 1 0 1))
