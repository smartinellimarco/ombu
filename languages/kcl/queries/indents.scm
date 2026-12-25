[
  (check_block)
  (if_entry)
  (if_item)
  (if_statement)
  (lambda)
  (mixin_list)
  (mixin_statement)
  (protocol_statement)
  (quantifier)
  (rule_statement)
  (schema_statement)
] @indent

[
  "elif"
  "else"
] @outdent

; What is left open
[
  (schema_statement)
  (protocol_statement)
  (mixin_statement)
  (rule_statement)
] @extend

(check_block
  ":" @extend .)

(ERROR
  [
    "check"
    "for"
    "if"
    "lambda"
    "mixin"
    "protocol"
    "rule"
    "schema"
  ] @opener) @indent @extend

(ERROR
  "=" @indent @extend)

(string) @opaque
