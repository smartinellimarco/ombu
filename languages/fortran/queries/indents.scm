; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (associate_statement)
  (block_construct)
  (block_data)
  (case_statement)
  (derived_type_definition)
  (do_loop)
  (enum)
  (enumeration_type)
  (forall_statement)
  (function)
  (if_statement)
  (interface)
  (module)
  (module_procedure)
  (program)
  (rank_statement)
  (submodule)
  (subroutine)
  (type_statement)
  (where_statement)
] @indent

; A line that goes on after &, whatever it starts with. The & it can start with is made up when it isn't there
("&" @anchor
  .
  (comment)*
  .
  "&" @indent @extend
  (#offset! @indent 0 0 0 1))

(ERROR
  "&" @anchor
  .
  (comment)*
  .
  "&" @indent @extend
  (#offset! @indent 0 0 0 1))

[
  (contains_statement)
  (else_clause)
  (elseif_clause)
  (elsewhere_clause)
  (end_associate_statement)
  (end_block_construct_statement)
  (end_block_data_statement)
  (end_do_loop_statement)
  (end_enum_statement)
  (end_enumeration_type_statement)
  (end_forall_statement)
  (end_function_statement)
  (end_if_statement)
  (end_interface_statement)
  (end_module_procedure_statement)
  (end_module_statement)
  (end_program_statement)
  (end_submodule_statement)
  (end_subroutine_statement)
  (end_type_statement)
  (end_where_statement)
] @outdent

[
  (preproc_directive)
  "#define"
  "#elif"
  "#else"
  "#endif"
  "#if"
  "#ifdef"
  "#ifndef"
  "#include"
] @margin

[
  (case_statement)
  (rank_statement)
  (type_statement)
] @extend

; What is left open
(ERROR
  [
    "associate"
    "block"
    "if"
    "where"
    (block_data_statement)
    (derived_type_statement)
    (do_statement)
    (function_statement)
    (interface_statement)
    (module_statement)
    (program_statement)
    (submodule_statement)
    (subroutine_statement)
  ] @opener) @indent @extend

; The cases are where the select is, and a bracket goes on below only by its &
(ERROR
  [
    "("
    "(/"
    "["
    "select"
  ] @opener) @indent.none
