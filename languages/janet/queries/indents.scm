; (head
;  argument
((par_tup_lit
  .
  (_) @anchor) @align
  (#not-kind-eq? @anchor "comment"))

; (head argument
;       argument
((par_tup_lit
  .
  [
    (sym_lit)
    (kwd_lit)
  ] @_head
  .
  (_) @anchor) @align
  (#not-kind-eq? @anchor "comment")
  (#same-line? @_head @anchor))

; (let (...)
;   body
;
; The spaces of the pattern: a line break typed after the head is part of it until the next parse.
((par_tup_lit
  .
  (sym_lit) @_head @anchor) @align
  (#match? @_head "^(fn|match|with(-[a-z]+)?|def-?|var-?|defn-?|varfn|defmacro-?|e?defer|loop|seq|tabseq|catseq|generate|coro|for|each[pk]?|case|cond|do|(def|var)global|defdyn|(if|when)(-[a-z]+)?|while|let|short-fn|try|unless|default|forever|upscope|repeat|forv|comp(when|if|time)|ev/[a-z-]+|label|prompt)\\s*$"
)
  (#offset! @anchor 0 1 0 1))

; The rest is aligned to what comes first
((par_arr_lit
  .
  (_) @anchor) @align
  (#not-kind-eq? @anchor "comment"))

((sqr_arr_lit
  .
  (_) @anchor) @align
  (#not-kind-eq? @anchor "comment"))

((sqr_tup_lit
  .
  (_) @anchor) @align
  (#not-kind-eq? @anchor "comment"))

((struct_lit
  .
  (_) @anchor) @align
  (#not-kind-eq? @anchor "comment"))

((tbl_lit
  .
  (_) @anchor) @align
  (#not-kind-eq? @anchor "comment"))

; What goes below a comment after what opens
((_
  [
    "("
    "["
    "{"
  ] @anchor
  .
  (comment)) @align
  (#offset! @anchor 0 1 0 1))

[
  (long_str_lit)
  (str_lit)
] @opaque

; What is left open
((ERROR
  "(" @opener
  .
  (_) @anchor) @align @extend
  (#not-kind-eq? @anchor "comment"))

((ERROR
  "(" @opener
  .
  [
    (sym_lit)
    (kwd_lit)
  ] @_head
  .
  (_) @anchor) @align @extend
  (#not-kind-eq? @anchor "comment")
  (#same-line? @_head @anchor))

((ERROR
  "(" @opener
  .
  (sym_lit) @_head @anchor) @align @extend
  (#match? @_head "^(fn|match|with(-[a-z]+)?|def-?|var-?|defn-?|varfn|defmacro-?|e?defer|loop|seq|tabseq|catseq|generate|coro|for|each[pk]?|case|cond|do|(def|var)global|defdyn|(if|when)(-[a-z]+)?|while|let|short-fn|try|unless|default|forever|upscope|repeat|forv|comp(when|if|time)|ev/[a-z-]+|label|prompt)\\s*$"
)
  (#offset! @anchor 0 1 0 1))

(ERROR
  [
    "["
    "{"
  ] @opener
  .
  (_) @anchor
  (#same-line? @opener @anchor)) @align @extend
