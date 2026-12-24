[
  (arguments)
  (check_block)
  (config)
  (config_comprehension)
  (if_entry)
  (if_item)
  (if_statement)
  (lambda)
  (list)
  (list_comprehension)
  (mixin_list)
  (mixin_statement)
  (parameters)
  (parenthesized_expression)
  (protocol_statement)
  (quantifier)
  (rule_statement)
  (schema_statement)
] @indent

[
  ")"
  "]"
  "elif"
  "else"
  "}"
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
