; From Helix (MPL-2.0).

(variable_term) @variable

(atom) @string.special.symbol

((atom) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "false" "true"))

((atom) @keyword.control
  (#any-of? @keyword.control "!" "fail"))

; A goal, and the clause that says how it holds
(functional_notation
  function: (atom) @function)

(functional_notation
  function: (atom) @function.builtin
  (#any-of? @function.builtin "abs"
    "abolish" "absolute_file_name" "append" "apply" "arg" "assert" "asserta" "assertion" "assertz" "atom"
    "atom_chars" "atom_codes" "atom_length" "atom_number" "atom_string" "atomic" "atomic_list_concat"
    "bagof" "between" "call" "call_cleanup" "catch" "char_code" "char_type" "close" "clause" "compare"
    "compound" "concat_atom" "consult" "copy_term" "current_op" "delete" "dif" "exclude" "exists_file"
    "fail" "findall" "flatten" "foldl" "forall" "format" "freeze" "functor" "garbage_collect" "get_attr"
    "get_char" "get_time" "ground" "halt" "ignore" "include" "integer" "is_list" "last" "length"
    "list_to_set" "listing" "maplist" "member" "memberchk" "msort" "must_be" "nb_getval" "nb_setval" "nl"
    "nonvar" "not" "nth0" "nth1" "number" "number_codes" "number_vars" "numlist" "once" "op" "open"
    "partition" "permutation" "phrase" "portray_clause" "predsort" "print" "print_message" "put_attr"
    "put_char" "random" "read" "read_term" "retract" "retractall" "reverse" "see" "seen" "select" "setof"
    "sort" "split_string" "statistics" "string" "string_chars" "string_codes" "string_concat"
    "string_length" "string_lower" "string_to_atom" "string_upper" "sub_atom" "sub_string" "subtract"
    "succ" "succ_or_zero" "sum_list" "sumlist" "tab" "tell" "term_to_atom" "throw" "told" "trace" "true"
    "union" "var" "var_number" "with_output_to" "write" "write_canonical" "write_term" "writeln" "writeq"))

(clause_term
  (atom) @function)

((clause_term
  (operator_notation
    .
    (atom) @function
    .
    (binary_operator) @_neck))
  (#any-of? @_neck "-->" ":-" "=>"))

((operator_notation
  (atom) @function
  .
  (binary_operator) @_of
  .
  (integer))
  (#any-of? @_of "/" "//"))

(clause_term
  (functional_notation
    (arg_list
      (variable_term) @variable.parameter)))

((clause_term
  (operator_notation
    .
    (functional_notation
      (arg_list
        (variable_term) @variable.parameter))
    .
    (binary_operator) @_neck))
  (#any-of? @_neck "-->" ":-" "=>"))

((variable_term) @variable.builtin
  (#eq? @variable.builtin "_"))

; Directives
(directive_head) @keyword.directive

(directive_term
  (functional_notation
    function: (atom) @keyword.directive))

(directive_term
  (functional_notation
    function: (atom) @keyword.control.import)
  (#any-of? @keyword.control.import "autoload"
    "consult" "ensure_loaded" "include" "load_files" "reexport" "use_foreign_library" "use_module"))

((directive_term
  (functional_notation
    function: (atom) @_module
    (arg_list
      .
      (atom) @namespace)))
  (#any-of? @_module "autoload" "module" "use_module"))

((functional_notation
  function: (atom) @_library
  (arg_list
    .
    (atom) @namespace))
  (#eq? @_library "library"))

; Literals
(double_quoted_list_notation) @string

(integer) @constant.numeric.integer

(float_number) @constant.numeric.float

; Signs
[
  (binary_operator)
  (prefix_operator)
  (prexif_operator)
  (semicolon)
] @operator

([
  (binary_operator)
  (prefix_operator)
  (prexif_operator)
] @keyword.operator
  (#match? @keyword.operator "^[a-z]"))

[
  (comma)
  (end)
  "|"
] @punctuation.delimiter

[
  (close)
  (close_curly)
  (close_list)
  (open)
  (open_ct)
  (open_curly)
  (open_list)
] @punctuation.bracket

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))

((comment) @comment.line.documentation
  (#match? @comment.line.documentation "^%[%!]"))

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/[*][*]"))
