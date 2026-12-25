; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (argument_list)
  (attribute_argument_list)
  (bracketed_argument_list)
  (collection_expression)
  (conditional_expression)
  (parameter_list)
  (parenthesized_expression)
  (switch_section)
  (tuple_expression)
  (tuple_type)
  (type_argument_list)
  (type_parameter_list)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

[
  (comment)
  (interpolated_string_expression)
  (raw_string_literal)
  (verbatim_string_literal)
] @opaque

; A `{` in a line of its own goes where what it is of starts, and what it has goes a level from there
([
  (accessor_declaration
    (block
      "{" @outdent) @indent)
  (anonymous_method_expression
    (block
      "{" @outdent) @indent)
  (array_creation_expression
    (initializer_expression
      "{" @outdent) @indent)
  (catch_clause
    (block
      "{" @outdent) @indent)
  (checked_statement
    (block
      "{" @outdent) @indent)
  (class_declaration
    (declaration_list
      "{" @outdent) @indent)
  (constructor_declaration
    (block
      "{" @outdent) @indent)
  (conversion_operator_declaration
    (block
      "{" @outdent) @indent)
  (destructor_declaration
    (block
      "{" @outdent) @indent)
  (do_statement
    (block
      "{" @outdent) @indent)
  (enum_declaration
    (enum_member_declaration_list
      "{" @outdent) @indent)
  (event_declaration
    (accessor_list
      "{" @outdent) @indent)
  (extension_declaration
    (extension_body
      "{" @outdent) @indent)
  (finally_clause
    (block
      "{" @outdent) @indent)
  (fixed_statement
    (block
      "{" @outdent) @indent)
  (for_statement
    (block
      "{" @outdent) @indent)
  (foreach_statement
    (block
      "{" @outdent) @indent)
  (if_statement
    consequence: (block
      "{" @outdent) @indent)
  (implicit_array_creation_expression
    (initializer_expression
      "{" @outdent) @indent)
  (implicit_object_creation_expression
    (initializer_expression
      "{" @outdent) @indent)
  (implicit_stackalloc_expression
    (initializer_expression
      "{" @outdent) @indent)
  (indexer_declaration
    (accessor_list
      "{" @outdent) @indent)
  (interface_declaration
    (declaration_list
      "{" @outdent) @indent)
  (lambda_expression
    (block
      "{" @outdent) @indent)
  (local_function_statement
    (block
      "{" @outdent) @indent)
  (lock_statement
    (block
      "{" @outdent) @indent)
  (method_declaration
    (block
      "{" @outdent) @indent)
  (namespace_declaration
    (declaration_list
      "{" @outdent) @indent)
  (object_creation_expression
    (initializer_expression
      "{" @outdent) @indent)
  (operator_declaration
    (block
      "{" @outdent) @indent)
  (property_declaration
    (accessor_list
      "{" @outdent) @indent)
  (record_declaration
    (declaration_list
      "{" @outdent) @indent)
  (recursive_pattern
    (property_pattern_clause
      "{" @outdent) @indent)
  (stackalloc_expression
    (initializer_expression
      "{" @outdent) @indent)
  (struct_declaration
    (declaration_list
      "{" @outdent) @indent)
  (switch_section
    (block
      "{" @outdent) @indent)
  (switch_statement
    (switch_body
      "{" @outdent) @indent)
  (try_statement
    (block
      "{" @outdent) @indent)
  (union_declaration
    (declaration_list
      "{" @outdent) @indent)
  (unsafe_statement
    (block
      "{" @outdent) @indent)
  (using_statement
    (block
      "{" @outdent) @indent)
  (while_statement
    (block
      "{" @outdent) @indent)
] @anchor)

(if_statement
  "else" @anchor
  alternative: (block
    "{" @outdent) @indent)

([
  (anonymous_object_creation_expression
    "{" @outdent)
  (switch_expression
    "{" @outdent)
  (with_expression
    "{" @outdent)
] @indent)

; The ones that are of nothing
((block) @indent
  (#has-parent? @indent "block" "global_statement"))

((initializer_expression) @indent
  (#not-has-parent? @indent "array_creation_expression" "implicit_array_creation_expression" "implicit_object_creation_expression" "implicit_stackalloc_expression" "object_creation_expression" "stackalloc_expression"))

; class A⏎ : B⏎ where C : D
([
  (class_declaration
    [
      (base_list)
      (type_parameter_constraints_clause)
    ] @indent)
  (constructor_declaration
    (constructor_initializer) @indent)
  (enum_declaration
    (base_list) @indent)
  (interface_declaration
    [
      (base_list)
      (type_parameter_constraints_clause)
    ] @indent)
  (local_function_statement
    (type_parameter_constraints_clause) @indent)
  (method_declaration
    (type_parameter_constraints_clause) @indent)
  (record_declaration
    [
      (base_list)
      (type_parameter_constraints_clause)
    ] @indent)
  (struct_declaration
    [
      (base_list)
      (type_parameter_constraints_clause)
    ] @indent)
] @anchor)

; int A()⏎ => b;
([
  (accessor_declaration
    (arrow_expression_clause) @indent)
  (constructor_declaration
    (arrow_expression_clause) @indent)
  (conversion_operator_declaration
    (arrow_expression_clause) @indent)
  (destructor_declaration
    (arrow_expression_clause) @indent)
  (indexer_declaration
    (arrow_expression_clause) @indent)
  (local_function_statement
    (arrow_expression_clause) @indent)
  (method_declaration
    (arrow_expression_clause) @indent)
  (operator_declaration
    (arrow_expression_clause) @indent)
  (property_declaration
    (arrow_expression_clause) @indent)
] @anchor)

((lambda_expression
  body: (_) @indent) @anchor
  (#not-kind-eq? @indent "block"))

((return_statement
  "return" @anchor
  (_) @indent)
  (#not-same-line? @anchor @indent))

((property_declaration
  "=" @anchor
  value: (_) @indent)
  (#not-same-line? @anchor @indent))

; What comes after a case, before it has anything
(switch_section
  ":" @indent @extend)

; `#region` goes with the code
("#" @margin
  .
  [
    (preproc_define)
    (preproc_endif)
    (preproc_error)
    (preproc_if)
    (preproc_line)
    (preproc_nullable)
    (preproc_pragma)
    (preproc_undef)
    (preproc_warning)
  ])

(preproc_else) @margin

(labeled_statement) @outdent

(query_expression) @align @anchor

((binary_expression) @indent
  (#not-first-on-line? @indent))

([
  (member_access_expression
    expression: (_) @_object
    "." @_dot)
  (invocation_expression
    function: (member_access_expression
      expression: (_) @_object
      "." @_dot))
] @indent
  (#one-line? @_object)
  (#not-same-line? @_object @_dot))

([
  (member_access_expression
    expression: (invocation_expression
      arguments: (argument_list
        ")" @_end))
    "." @_dot)
  (invocation_expression
    function: (member_access_expression
      expression: (invocation_expression
        arguments: (argument_list
          ")" @_end))
      "." @_dot))
] @indent
  (#not-same-line? @_end @_dot))

((variable_declarator
  "=" @_sign
  (_) @_value) @indent
  (#not-same-line? @_sign @_value)
  (#not-kind-eq? @_value "collection_expression" "initializer_expression"))

((assignment_expression
  "=" @_sign
  right: (_) @_value) @indent
  (#not-same-line? @_sign @_value)
  (#not-kind-eq? @_value "collection_expression" "initializer_expression"))

; if (a)⏎ b();
(if_statement
  consequence: (_) @indent
  (#not-kind-eq? @indent "block")) @anchor

(if_statement
  alternative: (_) @indent
  (#not-kind-eq? @indent "block")
  (#not-kind-eq? @indent "if_statement")) @anchor

(_
  body: (_) @indent
  (#has-parent? @indent "do_statement" "for_statement" "foreach_statement" "lock_statement" "using_statement" "while_statement")
  (#not-kind-eq? @indent "block")) @anchor

; What comes after a case is still in it, until something leaves it
(switch_section) @extend

(switch_section
  [
    (break_statement)
    (continue_statement)
    (goto_statement)
    (return_statement)
    (throw_statement)
  ] .) @extend.prevent-once

(switch_section
  (block
    [
      (break_statement)
      (continue_statement)
      (goto_statement)
      (return_statement)
      (throw_statement)
    ] .) .) @extend.prevent-once

; What is left open
(ERROR
  [
    "for"
    "foreach"
    "if"
    "using"
    "while"
  ] @opener
  "("
  ")" @indent @extend)

(ERROR
  "=" @opener) @indent @extend

(ERROR
  [
    "=>"
    "do"
    "else"
  ] @indent @extend)

; Nothing ended the statement
(ERROR
  [
    (invocation_expression)
    (variable_declaration)
  ] @indent @extend)

(ERROR
  [
    "class"
    "interface"
    "record"
    "struct"
  ] @opener
  .
  (identifier)
  .
  (type_parameter_list)?
  .
  ":") @indent @extend

((ERROR
  (identifier) @_label
  .
  ":" @indent @extend .)
  (#first-on-line? @_label))

(ERROR
  "from" @opener @anchor) @align @extend

(ERROR
  .
  (from_clause) @opener @anchor) @align @extend
