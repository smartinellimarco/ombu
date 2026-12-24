; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (aggregate_body)
  (aggregate_initializer)
  (anonymous_enum_declaration)
  (arguments)
  (array_literal)
  (asm_statement)
  (assert_arguments)
  (block_statement)
  (case_statement)
  (enum_declaration)
  (expression_statement)
  (named_arguments)
  (parameters)
  (template_arguments)
  (template_declaration)
  (template_parameters)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

[
  (comment)
  (string_literal)
] @opaque

; What goes below a `case`, before it has anything
(case_statement
  ":" @indent @extend)

; These have their braces with no block around: a `{` in its own line is not in
(anonymous_enum_declaration
  "{" @outdent)

(asm_statement
  "{" @outdent)

(attribute_declaration
  "{") @indent

(attribute_declaration
  "{" @outdent)

(enum_declaration
  "{" @outdent)

(template_declaration
  "{" @outdent)

(conditional_declaration
  [
    "{"
    (else)
  ] @outdent)

; A chain of `else version` is one level, the one of the first
((conditional_declaration) @indent
  (#not-has-parent? @indent "conditional_declaration"))

(conditional_declaration
  "{"
  (conditional_declaration) @indent
  "}")

; The style of the language puts `private:` where the class starts
(aggregate_body
  (attribute_declaration
    ":"
    .) @outdent)

; A body of one statement, without braces
((if_statement
  consequence: (scope_statement
    (_) @indent)) @anchor
  (#not-kind-eq? @indent "block_statement"))

((if_statement
  (else) @anchor
  alternative: (scope_statement
    (_) @indent))
  (#not-kind-eq? @indent "block_statement" "if_statement"))

((foreach_statement
  body: (scope_statement
    (_) @indent)) @anchor
  (#not-kind-eq? @indent "block_statement"))

((for_statement
  body: (scope_statement
    (_) @indent)) @anchor
  (#not-kind-eq? @indent "block_statement"))

((while_statement
  body: (scope_statement
    (_) @indent)) @anchor
  (#not-kind-eq? @indent "block_statement"))

; What goes below its sign
((auto_declaration
  "=" @_sign
  value: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

((declarator
  "=" @_sign
  (_) @_value) @indent
  (#not-same-line? @_sign @_value))

; What comes after a case is still in it, until something leaves it
(case_statement) @extend

(case_statement
  [
    (break_statement)
    (continue_statement)
    (goto_statement)
    (return_statement)
  ] .) @extend.prevent-once

; What is left open
(ERROR
  [
    (else)
    "="
  ] @indent @extend)

(ERROR
  [
    (for)
    (foreach)
    (if)
    (while)
  ] @opener
  .
  (if_condition) @indent @extend)

(ERROR
  [
    (case)
    (default)
  ] @opener
  ":" @indent @extend)
