; (do ((a b c))
;     ((d) e)
;   f)
((list
  .
  (symbol) @anchor
  .
  (_)
  .
  (_) @align)
  (#any-of? @anchor "do" "receive")
  (#offset! @anchor 0 3 0 3))

; (call-with-values
;     a
;   b)
((list
  .
  (symbol) @anchor
  .
  (_) @align)
  (#match? @anchor "^call-with-values\\s*$")
  (#offset! @anchor 0 3 0 3))

; (head
;  argument
((list
  .
  (_) @anchor) @align
  (#not-kind-eq? @anchor "comment"))

; (head argument
;       argument
((list
  .
  (symbol) @_head
  .
  (_) @anchor) @align
  (#not-kind-eq? @anchor "comment")
  (#same-line? @_head @anchor))

; (let (...)
;   body
;
; The spaces of the pattern: a line break typed after the head is part of it until the next parse.
((list
  .
  (symbol) @_head @anchor) @align
  (#match? @_head "^(define[a-z*-]*|library|module|(let|letrec)(-[a-z]+)?\\*?(-values)?|lambda|λ|named-lambda|case-lambda|fluid-let|parameterize|begin|delay|do|case|when|unless|guard|syntax-rules|syntax-case|with-[a-z-]+|call-with-[a-z-]+|export|while|receive|match(-[a-z]+)?\\*?|opt-lambda|test-group)\\s*$"
)
  (#offset! @anchor 0 1 0 1))

; The rest is aligned to what comes first
((vector
  .
  (_) @anchor) @align
  (#not-kind-eq? @anchor "comment"))

; What goes below a comment after what opens
((_
  [
    "("
    "["
  ] @anchor
  .
  (comment)) @align
  (#offset! @anchor 0 1 0 1))

; What is left open
((ERROR
  "(" @opener
  .
  (_) @anchor) @align @extend
  (#not-kind-eq? @anchor "comment"))

((ERROR
  "(" @opener
  .
  (symbol) @_head
  .
  (_) @anchor) @align @extend
  (#not-kind-eq? @anchor "comment")
  (#same-line? @_head @anchor))

((ERROR
  "(" @opener
  .
  (symbol) @_head @anchor) @align @extend
  (#match? @_head "^(define[a-z*-]*|library|module|(let|letrec)(-[a-z]+)?\\*?(-values)?|lambda|λ|named-lambda|case-lambda|fluid-let|parameterize|begin|delay|do|case|when|unless|guard|syntax-rules|syntax-case|with-[a-z-]+|call-with-[a-z-]+|export|while|receive|match(-[a-z]+)?\\*?|opt-lambda|test-group)\\s*$"
)
  (#offset! @anchor 0 1 0 1))

(ERROR
  "[" @opener
  .
  (_) @anchor
  (#same-line? @opener @anchor)) @align @extend

[
  (block_comment)
  (string)
] @opaque

((ERROR
  "(" @opener
  .
  (symbol) @anchor
  .
  (_) .) @align @extend
  (#any-of? @anchor "do" "receive")
  (#offset! @anchor 0 3 0 3))

((ERROR
  "(" @opener
  .
  (symbol) @anchor .) @align @extend
  (#match? @anchor "^call-with-values\\s*$")
  (#offset! @anchor 0 3 0 3))
