; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (asm_procedure)
  (bit_field_type)
  (call_expression)
  (enum_type)
  (map)
  (matrix)
  (parameters)
  (parenthesized_expression)
  (struct)
  (struct_type)
  (switch_case)
  (tuple_type)
  (union_type)
] @indent

; What opens the lines of a declaration is its own line, below its attributes
(bit_field_declaration
  "bit_field" @anchor) @indent

(enum_declaration
  "enum" @anchor) @indent

(import_declaration
  "import" @anchor
  "{") @indent

(overloaded_procedure_declaration
  "proc" @anchor) @indent

(struct_declaration
  "struct" @anchor) @indent

(union_declaration
  "union" @anchor) @indent

((block) @indent
  (#not-has-parent? @indent procedure))

; `where` can be in a line of its own
(procedure
  "proc" @anchor
  [
    (block)
    (where_clause)
  ] @indent)

; case .Ident, .Integer,
;      .Float:
((switch_case
  "case"
  .
  (_) @anchor
  condition: (_) @align)
  (#not-same-line? @anchor @align))

[
  ")"
  "]"
] @outdent

; The cases of a `switch` are at its margin, and so is its `}`
((_
  "}" @outdent) @_outer
  (#not-kind-eq? @_outer "switch_statement"))

(switch_case
  "case" @anchor
  ":" @indent @extend)

; What comes after a case is still in it, until something leaves it
(switch_case) @extend

(switch_case
  [
    (break_statement)
    (continue_statement)
    (fallthrough_statement)
    (return_statement)
  ] .) @extend.prevent-once

; What is left open
(ERROR
  "switch"
  .
  (_)
  .
  "{" @opener) @indent.none

[
  (block_comment)
  (string)
] @opaque
