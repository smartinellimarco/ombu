; inherits: _scheme

; What DrRacket's own table says of a head, and any with its names
((list
  .
  (symbol) @_head @anchor) @align
  (#match? @_head "^(def|with-|for\\*?(/|$)|begin|(big-bang|call-with-(in|out)put-file\\*?|cases|class\\*?|cond|datum-case|delay|do:|field|for-all|inherit(-field|/super)?|init(-field)?|instantiate|interface|kernel-syntax-case|let(rec)?-syntax(es)?(\\+values)?|let-struct|let/[ce]c:?|(let|letrec)\\*?(-values)?:|local|make-object|match\\*?(-(define(-values)?|lambda\\*?|let\\*?|letrec))?|mixin|module[*+]?|override|parameterize\\*?|pattern|private|provide|public|p?case-lambda:?|p?define:|p?lambda:|popt-lambda:|quasisyntax/loc|rec|recur|require|send\\*|shared|splicing-[a-z*+-]+|struct(-copy|:)?|super-instantiate|syntax-(case\\*?|id-rules|parameterize|parse|parser|rules)|syntax/loc|type-case|(compound-)?unit|λ:)\\s*$)"
)
  (#offset! @anchor 0 1 0 1))

; (cond [a b]
;       [c d])
((list
  .
  (symbol) @_head
  .
  (_) @anchor) @align
  (#match? @_head "^(begin|begin0|cond|delay|inherit|init|override|private|provide|public|require)$")
  (#not-kind-eq? @anchor "comment")
  (#same-line? @_head @anchor))

; (for/fold ([a b])
;           ([c d])
;   e)
((list
  .
  (symbol) @_head
  .
  (_) @anchor
  .
  (list
    [
      "("
      "["
    ] @align))
  (#match? @_head "^for\\*?/(fold|lists):?$")
  (#same-line? @_head @anchor))

((list
  .
  (symbol) @_head
  .
  (_) @anchor .) @align
  (#match? @_head "^for\\*?/(fold|lists):?$")
  (#same-line? @_head @anchor))

; What is left open
((ERROR
  "(" @opener
  .
  (symbol) @_head @anchor) @align @extend
  (#match? @_head "^(def|with-|for\\*?(/|$)|begin|(big-bang|call-with-(in|out)put-file\\*?|cases|class\\*?|cond|datum-case|delay|do:|field|for-all|inherit(-field|/super)?|init(-field)?|instantiate|interface|kernel-syntax-case|let(rec)?-syntax(es)?(\\+values)?|let-struct|let/[ce]c:?|(let|letrec)\\*?(-values)?:|local|make-object|match\\*?(-(define(-values)?|lambda\\*?|let\\*?|letrec))?|mixin|module[*+]?|override|parameterize\\*?|pattern|private|provide|public|p?case-lambda:?|p?define:|p?lambda:|popt-lambda:|quasisyntax/loc|rec|recur|require|send\\*|shared|splicing-[a-z*+-]+|struct(-copy|:)?|super-instantiate|syntax-(case\\*?|id-rules|parameterize|parse|parser|rules)|syntax/loc|type-case|(compound-)?unit|λ:)\\s*$)"
)
  (#offset! @anchor 0 1 0 1))

((ERROR
  "(" @opener
  .
  (symbol) @_head
  .
  (_) @anchor) @align @extend
  (#match? @_head "^(begin|begin0|cond|delay|inherit|init|override|private|provide|public|require)$")
  (#not-kind-eq? @anchor "comment")
  (#same-line? @_head @anchor))

((ERROR
  "(" @opener
  .
  (symbol) @_head
  .
  (_) @anchor .) @align @extend
  (#match? @_head "^for\\*?/(fold|lists):?$")
  (#same-line? @_head @anchor))
