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
  (#match? @_head "^(define[a-z*-]*|library|module|(let|letrec)(-[a-z]+)?\\*?(-values)?|lambda|λ|named-lambda|case-lambda|fluid-let|parameterize|begin|delay|do|case|when|unless|guard|syntax-rules|syntax-case|with-[a-z-]+|call-with-[a-z-]+|export|while)\\s*$"
)
  (#offset! @anchor 0 1 0 1))

; The rest is aligned to what comes first
(vector
  .
  (_) @anchor) @align

(byte_vector
  .
  (_) @anchor) @align
