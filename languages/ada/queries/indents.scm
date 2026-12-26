; What is long goes on two columns in, as gnatpp leaves it
([
  (assignment_statement)
  (aspect_association)
  (attribute_definition_clause)
  (body_stub)
  (component_clause)
  (component_declaration)
  (delay_relative_statement)
  (delay_until_statement)
  (derived_type_definition)
  (discriminant_specification)
  (entry_declaration)
  (exception_declaration)
  (exception_renaming_declaration)
  (exit_statement)
  (formal_abstract_subprogram_declaration)
  (formal_complete_type_declaration)
  (formal_concrete_subprogram_declaration)
  (formal_object_declaration)
  (formal_package_declaration)
  (full_type_declaration)
  (generic_instantiation)
  (generic_renaming_declaration)
  (goto_statement)
  (number_declaration)
  (object_declaration)
  (object_renaming_declaration)
  (package_renaming_declaration)
  (parameter_specification)
  (pragma_g)
  (private_extension_declaration)
  (private_type_declaration)
  (procedure_call_statement)
  (raise_expression)
  (raise_statement)
  (simple_return_statement)
  (subtype_declaration)
  (use_clause)
  (with_clause)
] @align @anchor
  (#offset! @anchor 0 2 0 2))

; function A
;   (B : C)
;   return D
; is
((function_specification
  "function" @anchor
  [
    (formal_part)
    (result_profile)
  ] @align)
  (#offset! @anchor 0 2 0 2))

((procedure_specification
  "procedure" @anchor
  (formal_part) @align)
  (#offset! @anchor 0 2 0 2))

([
  (elsif_statement_item
    "elsif" @anchor
    .
    (_) @align)
  (if_statement
    "if" @anchor
    .
    (_) @align)
  (iteration_scheme
    [
      "for"
      "while"
    ] @anchor
    .
    (_) @align)
]
  (#offset! @anchor 0 2 0 2))

; overriding
; function A
;   (B : C)
([
  (expression_function_declaration
    (function_specification) @anchor
    [
      "("
      (_)
    ] @align)
  (generic_subprogram_declaration
    [
      (function_specification)
      (procedure_specification)
    ] @anchor
    (_) @align)
  (null_procedure_declaration
    (procedure_specification) @anchor
    (_) @align)
  (subprogram_declaration
    [
      (function_specification)
      (procedure_specification)
    ] @anchor
    (_) @align)
  (subprogram_renaming_declaration
    [
      (function_specification)
      (procedure_specification)
    ] @anchor
    (_) @align)
]
  (#offset! @anchor 0 2 0 2))

; function A (B : C)
;    return D
; is (E)
(function_specification
  "function" @anchor
  (result_profile) @align @indent.always)

(function_specification
  (formal_part
    "("
    .
    (_) @anchor)
  (result_profile) @align)

(expression_function_declaration
  (function_specification) @anchor
  "is" @align)

[
  (accept_statement)
  (asynchronous_select)
  (block_statement)
  (case_statement)
  (conditional_entry_call)
  (declare_expression)
  (entry_body)
  (enumeration_aggregate)
  (extended_return_statement)
  (formal_part)
  (generic_formal_part)
  (if_statement)
  (loop_statement)
  (package_body)
  (package_declaration)
  (protected_body)
  (protected_type_declaration)
  (record_definition)
  (record_representation_clause)
  (selective_accept)
  (single_protected_declaration)
  (single_task_declaration)
  (task_body)
  (task_type_declaration)
  (timed_entry_call)
  (variant_part)
] @indent

; overriding
; procedure A is
;    B
(subprogram_body
  [
    (function_specification)
    (procedure_specification)
  ] @anchor) @indent

; (A => B,
;  C => D)
((_
  .
  "(" @_open
  .
  (_) @anchor) @align
  (#same-line? @_open @anchor))

; What has a name, and what goes on after it
([
  (array_component_association
    (discrete_choice_list) @anchor
    (_) @align)
  (parameter_association
    (component_choice_list) @anchor
    (_) @align)
  (record_component_association_list
    (component_choice_list) @anchor
    .
    (_) @align)
  (parameter_association
    .
    (expression) @align @anchor)
  (_
    "("
    .
    (expression) @align @anchor)
]
  (#offset! @anchor 0 2 0 2))

; (A
;  and then B)
(_
  "("
  .
  (expression
    [
      "and"
      "or"
      "xor"
      (binary_adding_operator)
    ] @align) @anchor)

; "a"
; & "b"
(expression
  .
  (_) @anchor
  (binary_adding_operator) @align)

; type A is
;   new B
; with record
(full_type_declaration
  "type" @anchor
  (derived_type_definition
    (record_extension_part) @align))

(parameter_association
  (expression
    [
      "and"
      "or"
      "xor"
      (binary_adding_operator)
    ] @align) @anchor)

(if_expression) @align @anchor

[
  (case_expression)
  (case_expression_alternative)
  (quantified_expression)
] @align @anchor @indent.always

; The `begin` of a block with no `declare` starts it
[
  (ERROR
    "begin" @outdent)
  (_
    (_)
    "begin" @outdent)
  (block_statement
    "declare"
    "begin" @outdent)
]

[
  ")"
  "else"
  "elsif"
  "end"
  "is"
  "then"
] @outdent

[
  (handled_sequence_of_statements
    "exception" @outdent)
  (loop_statement
    (iteration_scheme)
    "loop" @outdent)
  (package_declaration
    "private" @outdent)
  (protected_definition
    "private" @outdent)
  (selective_accept
    "or" @outdent)
  (task_definition
    "private" @outdent)
  (timed_entry_call
    "or" @outdent)
]

; What a `when` opens goes on until the next one
[
  (case_statement_alternative)
  (exception_handler)
  (variant)
] @indent @extend

; What is left open
(ERROR
  [
    "case"
    "declare"
    "if"
    "loop"
    "package"
    "record"
    "select"
    "task"
  ] @opener) @indent @extend

(ERROR
  [
    (function_specification)
    (procedure_specification)
  ] @opener
  .
  "is") @indent @extend

((procedure_specification
  "procedure" @anchor
  .
  (_) @align @extend .)
  (#offset! @anchor 0 2 0 2))

; function A return B with
;   Pre => C
((ERROR
  [
    "subtype"
    "type"
    (function_specification)
    (procedure_specification)
  ] @anchor
  "with" @align @extend .)
  (#same-line? @anchor @align)
  (#offset! @anchor 0 2 0 2))

; function A (B : C)
;             return D
(ERROR
  "function" @_before
  .
  (_) @_name
  .
  (formal_part
    .
    "("
    .
    (_) @anchor) @align @extend .)

(ERROR
  [
    "do"
    "generic"
  ] @indent @extend)

(generic_formal_part) @extend

; raise A with
;   "b"
((ERROR
  "raise" @anchor
  .
  (_)
  .
  "with" @align @extend .)
  (#offset! @anchor 0 2 0 2))

(ERROR
  "procedure" @opener
  .
  (identifier)
  .
  "is") @indent @extend

((ERROR
  [
    "function"
    "procedure"
  ] @anchor
  .
  (identifier) @align @extend .)
  (#offset! @anchor 0 2 0 2))

((ERROR
  "type" @anchor
  .
  (identifier)
  .
  "is" @align @extend .)
  (#offset! @anchor 0 2 0 2))

((ERROR
  "(" @opener
  .
  (_) @anchor) @align @extend
  (#same-line? @opener @anchor))

; A : B :=
;   C
((ERROR
  (identifier) @anchor
  .
  ":" @_sign
  [
    ":="
    (binary_adding_operator)
  ] @align @extend .)
  (#first-on-line? @anchor)
  (#offset! @anchor 0 2 0 2))

((ERROR
  (_) @anchor
  .
  [
    ":="
    "=>"
  ] @align @extend .)
  (#first-on-line? @anchor)
  (#offset! @anchor 0 2 0 2))

((ERROR
  (_) @anchor
  .
  ":="
  (binary_adding_operator) @align @extend .)
  (#first-on-line? @anchor)
  (#offset! @anchor 0 2 0 2))

; (A &
;    B
((ERROR
  [
    "("
    ","
    "=>"
  ] @_before
  .
  (term) @anchor
  (binary_adding_operator) @align @extend .)
  (#same-line? @_before @anchor)
  (#offset! @anchor 0 2 0 2))

((ERROR
  [
    "("
    ","
    "=>"
  ] @_before
  .
  (term) @anchor
  (binary_adding_operator) @align @extend .)
  (#not-same-line? @_before @anchor))

; when A =>
;    B
((ERROR
  _ @_before
  .
  "=>" @indent @extend .)
  (#not-first-on-line? @_before))

(ERROR
  "exception" @indent @extend)
