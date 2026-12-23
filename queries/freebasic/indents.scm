; From Helix (MPL-2.0).

[
  (do_statement)
  (for_statement)
  (function_declaration)
  (if_statement)
  (sub_declaration)
  (while_statement)
] @indent

(ERROR
  [
    "DO"
    "FOR"
    "FUNCTION"
    "SUB"
    "THEN"
    "WHILE"
  ] @indent @extend)

[
  "ELSE"
  "END FUNCTION"
  "END IF"
  "END SUB"
  "LOOP"
  "NEXT"
  "WEND"
] @outdent
