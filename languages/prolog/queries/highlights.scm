; From Helix (MPL-2.0).

(variable) @variable

(atom) @string.special.symbol

((atom) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "false" "true"))

((atom) @keyword.control
  (#any-of? @keyword.control "!" "fail"))

; module:goal
((infix
  left: (atom) @namespace
  operator: (operator) @_of)
  (#eq? @_of ":"))

; A goal, and the clause that says how it holds
(compound
  function: (atom) @function)

(compound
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

[
  (clause
    (atom) @function)
  (rule
    head: [
      (atom) @function
      (conjunction
        .
        (atom) @function)
    ])
]

; A goal with no arguments is one where a clause, or what controls it, asks for a goal
([
  (rule
    body: [
      (atom) @function
      (braces
        (atom) @function)
      (parenthesized
        (atom) @function)
    ])
  (conjunction
    [
      (atom) @function
      (braces
        (atom) @function)
      (parenthesized
        (atom) @function)
    ])
]
  (#not-any-of? @function "!" "fail" "false" "true"))

([
  (infix
    left: [
      (atom) @function
      (braces
        (atom) @function)
      (parenthesized
        (atom) @function)
    ]
    operator: (operator) @_of)
  (infix
    operator: (operator) @_of
    right: [
      (atom) @function
      (braces
        (atom) @function)
      (parenthesized
        (atom) @function)
    ])
]
  (#any-of? @_of "*->" "->" ";")
  (#not-any-of? @function "!" "fail" "false" "true"))

((infix
  operator: (operator) @_of
  right: (atom) @function)
  (#eq? @_of ":")
  (#not-has-parent? @_of "items"))

((prefix
  operator: (operator) @_of
  (atom) @function)
  (#eq? @_of "\\+")
  (#not-any-of? @function "!" "fail" "false" "true"))

((atom) @function.builtin
  (#any-of? @function.builtin "garbage_collect" "halt" "listing" "nl" "repeat" "seen" "told" "trace"))

; name/2
((infix
  left: [
    (atom) @function
    (infix
      right: (atom) @function)
    (parenthesized
      (atom) @function)
  ]
  operator: (operator) @_of
  right: (integer))
  (#any-of? @_of "/" "//"))

[
  (clause
    (compound
      arguments: (arguments
        (variable) @variable.parameter)))
  (rule
    head: [
      (compound
        arguments: (arguments
          (variable) @variable.parameter))
      (conjunction
        .
        (compound
          arguments: (arguments
            (variable) @variable.parameter)))
    ])
]

((variable) @variable.builtin
  (#eq? @variable.builtin "_"))

; Dicts: point{x: 1}, Point.x
(dict
  tag: (atom) @type)

((dict
  (items
    (infix
      left: (atom) @variable.other.member
      operator: (operator) @_of)))
  (#eq? @_of ":"))

(member
  "."
  (atom) @variable.other.member)

(member
  "."
  (compound
    function: (atom) @function.method))

; Directives
((directive
  (neck) @_neck
  [
    (atom) @keyword.directive
    (compound
      function: (atom) @keyword.directive)
  ])
  (#eq? @_neck ":-"))

(directive
  (compound
    function: (atom) @keyword.control.import)
  (#any-of? @keyword.control.import "autoload"
    "consult" "ensure_loaded" "include" "load_files" "reexport" "use_foreign_library" "use_module"))

((directive
  (compound
    function: (atom) @_module
    arguments: (arguments
      .
      (atom) @namespace)))
  (#any-of? @_module "autoload" "module" "use_module"))

((compound
  function: (atom) @_library
  arguments: (arguments
    .
    (atom) @namespace))
  (#eq? @_library "library"))

; Literals
(string) @string

(escape_sequence) @constant.character.escape

(character) @constant.character

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(shebang) @keyword.directive

; Signs
[
  (neck)
  (operator)
] @operator

((operator) @keyword.operator
  (#match? @keyword.operator "^[a-z]"))

(directive
  (neck) @keyword.directive)

((directive
  (prefix
    operator: (operator) @keyword.directive))
  (#match? @keyword.directive "^[a-z]"))

[
  ","
  "."
  "|"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "[]"
  "]"
  "{"
  "{}"
  "}"
] @punctuation.bracket

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))

((comment) @comment.line.documentation
  (#match? @comment.line.documentation "^%[%!]"))

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/[*][*]"))
