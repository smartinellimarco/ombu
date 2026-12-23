; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(ident) @variable

; Types
(type_builtin) @type.builtin

"Array" @type.builtin

(annot_atom
  ty: (types
    (infix_expr
      (applicative
        (record_operand
          (atom
            (ident) @type))))))

(annot_atom
  ty: (types
    (infix_expr
      (applicative
        (record_operand
          (record_operation_chain
            id: (ident) @type))))))

(forall
  ids: (ident) @type.parameter)

[
  (enum_tag)
  (raw_enum_tag)
] @type.enum.variant

; Members and parameters
(field_path_elem
  (ident) @variable.other.member)

(record_operation_chain
  id: (ident) @variable.other.member)

(field_pattern
  id: (ident) @variable.other.member)

(record_include
  id: (ident) @variable.other.member)

(record_include_list
  ids: (ident) @variable.other.member)

(last_field_pat
  (ident) @variable.parameter)

(pattern_fun
  pat: (ident) @variable.parameter)

(pattern_fun
  alias: (ident) @variable.parameter)

; Functions
(let_binding
  pat: (pattern
    pat: (ident) @function)
  t1: (term
    (uni_term
      (fun_expr))))

(field_def
  path: (field_path
    (field_path_elem
      (ident) @function)
    .)
  t: (term
    (uni_term
      (fun_expr))))

(applicative
  t1: (applicative
    .
    (record_operand
      (atom
        (ident) @function))))

(applicative
  t1: (applicative
    .
    (record_operand
      (record_operation_chain
        id: (ident) @function))))

(infix_expr
  op: (infix_b_op_6) @_operator
  t2: (infix_expr
    (applicative
      .
      (record_operand
        (atom
          (ident) @function))))
  (#eq? @_operator "|>"))

(infix_expr
  op: (infix_b_op_6) @_operator
  t2: (infix_expr
    (applicative
      .
      (record_operand
        (record_operation_chain
          id: (ident) @function))))
  (#eq? @_operator "|>"))

(builtin) @function.builtin

; Literals
[
  (static_string)
  (str_chunks)
] @string

(str_esc_char) @constant.character.escape

[
  (interpolation_start)
  (interpolation_end)
] @punctuation.special

[
  (num_literal)
  (signed_num_literal)
] @constant.numeric

(bool) @constant.builtin.boolean

"null" @constant.builtin

"_" @variable.builtin

(comment) @comment.line

(annot_atom
  doc: (static_string) @comment.block.documentation)

; Keywords
[
  "as"
  "forall"
  "in"
  "include"
] @keyword

"let" @keyword.storage.type

[
  "default"
  "doc"
  "force"
  "not_exported"
  "optional"
  "priority"
  "rec"
] @keyword.storage.modifier

"fun" @keyword.function

"or" @keyword.operator

[
  "else"
  "if"
  "match"
  "then"
] @keyword.control.conditional

"import" @keyword.control.import

; Signs
[
  "!"
  "!="
  "%"
  "&"
  "&&"
  "*"
  "+"
  "++"
  "-"
  "->"
  ".."
  "/"
  "<"
  "<="
  "="
  "=="
  "=>"
  ">"
  ">="
  "?"
  "@"
  "|"
  "|>"
  "||"
] @operator

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "[|"
  "]"
  "{"
  "|]"
  "}"
] @punctuation.bracket
