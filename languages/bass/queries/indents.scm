; (head
;  argument
(list
  .
  (_) @anchor) @align

; (head argument
;       argument
((list
  .
  (symbol) @_head
  .
  (_) @anchor) @align
  (#same-line? @_head @anchor))

; (let (...)
;   body
;
; The spaces of the pattern: a line break typed after the head is part of it until the next parse.
((list
  .
  (symbol) @_head @anchor) @align
  (#match? @_head "^(def(n|op)?|fn|op|let|case|cond|if|when|each|for|do|provide|from|with-[a-z-]+)\\s*$")
  (#offset! @anchor 0 1 0 1))

; The rest is aligned to what comes first
(cons
  .
  (_) @anchor) @align

(scope
  .
  (_) @anchor) @align

; What is left open
(ERROR
  "(" @opener
  .
  (_) @anchor) @align @extend

((ERROR
  "(" @opener
  .
  (symbol) @_head
  .
  (_) @anchor) @align @extend
  (#same-line? @_head @anchor))

((ERROR
  "(" @opener
  .
  (symbol) @_head @anchor) @align @extend
  (#match? @_head "^(def(n|op)?|fn|op|let|case|cond|if|when|each|for|do|provide|from|with-[a-z-]+)\\s*$")
  (#offset! @anchor 0 1 0 1))

(ERROR
  [
    "["
    "{"
  ] @opener
  .
  (_) @anchor
  (#same-line? @opener @anchor)) @align @extend
