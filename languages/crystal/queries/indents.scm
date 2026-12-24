; From Helix (MPL-2.0).

[
  (annotation_def)
  (argument_list)
  (array)
  (assign)
  (begin)
  (block)
  (c_struct_def)
  (call)
  (case)
  (class_def)
  (const_assign)
  (enum_def)
  (fun_def)
  (hash)
  (if)
  (index_call)
  (lib_def)
  (macro_def)
  (method_def)
  (module_def)
  (named_tuple)
  (param_list)
  (proc)
  (select)
  (struct_def)
  (tuple)
  (union_def)
  (unless)
  (until)
  (while)
] @indent

[
  ")"
  "]"
  "else"
  "elsif"
  "end"
  "ensure"
  "rescue"
  "when"
  "}"
] @outdent

[
  (comment)
  (heredoc_body)
  (string)
] @opaque

(in
  "in" @outdent)

; What is left open
(ERROR
  [
    "begin"
    "case"
    "class"
    "def"
    "do"
    "enum"
    "for"
    "if"
    "lib"
    "macro"
    "module"
    "struct"
    "unless"
    "until"
    "while"
  ] @opener) @indent @extend

(ERROR
  [
    "+"
    "."
    ":"
    "="
    "?"
    "|"
  ] @indent @extend)
