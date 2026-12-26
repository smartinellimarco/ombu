; From Helix (MPL-2.0).

[
  (argument_list)
  (assignment)
  (block)
  (call)
  (case
    (of_branch))
  (cast)
  (concept_declaration)
  (conditional_declaration)
  (converter_declaration)
  (defer)
  (do_block)
  (enum_declaration)
  (for)
  (func_declaration)
  (func_expression)
  (if)
  (iterator_declaration)
  (iterator_expression)
  (macro_declaration)
  (method_declaration)
  (object_declaration)
  (pragma_statement)
  (proc_declaration)
  (proc_expression)
  (static_statement)
  (template_declaration)
  (try)
  (tuple_type)
  (variable_declaration)
  (variant_declaration
    (of_branch))
  (when)
  (while)
] @indent

[
  (block)
  (case
    (of_branch))
  (concept_declaration)
  (conditional_declaration)
  (converter_declaration)
  (defer)
  (do_block)
  (enum_declaration)
  (for)
  (func_declaration)
  (func_expression)
  (if)
  (iterator_declaration)
  (iterator_expression)
  (macro_declaration)
  (method_declaration)
  (object_declaration)
  (pragma_statement)
  (proc_declaration)
  (proc_expression)
  (static_statement)
  (template_declaration)
  (try)
  (variant_declaration
    (of_branch))
  (when)
  (while)
] @extend

; What a call takes as a block, as `suite "a":`
(call
  (argument_list
    (statement_list)
    .)) @extend

; A section with what it declares in the lines below
((const_section
  "const" @_open
  .
  [
    (block_comment)
    (comment)
  ]*
  .
  (_) @_first) @indent @extend
  (#not-same-line? @_open @_first))

((let_section
  "let" @_open
  .
  [
    (block_comment)
    (comment)
  ]*
  .
  (_) @_first) @indent @extend
  (#not-same-line? @_open @_first))

((type_section
  "type" @_open
  .
  [
    (block_comment)
    (comment)
  ]*
  .
  (_) @_first) @indent @extend
  (#not-same-line? @_open @_first))

((using_section
  "using" @_open
  .
  [
    (block_comment)
    (comment)
  ]*
  .
  (_) @_first) @indent @extend
  (#not-same-line? @_open @_first))

((var_section
  "var" @_open
  .
  [
    (block_comment)
    (comment)
  ]*
  .
  (_) @_first) @indent @extend
  (#not-same-line? @_open @_first))

; One of those that has nothing yet
(ERROR
  [
    "const"
    "let"
    "type"
    "var"
  ] @indent
  .) @extend

; `proc a() {.importc.}` is all there is of it
((_
  (pragma_list) @extend.prevent-once .)
  (#not-has-parent? @extend.prevent-once "ERROR"))

; What is on the line of its head ends there
((_
  [
    ":"
    "="
  ] @_sign
  (statement_list
    .
    (_) @_first) @extend.prevent-once)
  (#same-line? @_sign @_first))

[
  (break_statement)
  (continue_statement)
  (raise_statement)
  (return_statement)
] @extend.prevent-once

((infix_expression) @indent
  (#not-has-ancestor? @indent "argument_list"
    "array_construction" "curly_construction" "parenthesized" "tuple_construction"))

(elif_branch
  "elif" @outdent)

(else_branch
  "else" @outdent)

(except_branch
  "except" @outdent)

(finally_branch
  "finally" @outdent)

(of_branch
  "of" @outdent)

[
  (block_comment)
  (block_documentation_comment)
  (long_string_literal)
] @opaque

(enum_type
  "enum" @indent @extend .)

(object_type
  "object" @indent @extend .)

; var
;   a = b
((var_type) @indent @extend
  (#eq? @indent "var"))
