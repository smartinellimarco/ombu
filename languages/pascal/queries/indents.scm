[
  (array_constant)
  (asm_block)
  (block)
  (case_statement)
  (class_type)
  (const_section)
  (enum_type)
  (exports_clause)
  (finalization_section)
  (helper_type)
  (initialization_section)
  (interface_type)
  (label_section)
  (parameters)
  (property_declaration)
  (record_constant)
  (record_type)
  (repeat_statement)
  (try_statement)
  (type_section)
  (uses_clause)
  (var_section)
] @indent

(call_expression
  (arguments
    "(" @anchor)) @indent

[
  (index_expression)
  (parenthesized_expression)
  (set)
] @indent

; A procedure inside of another, and what is said of one in the lines after its heading
(procedure_definition
  .
  _ @anchor
  (procedure_definition) @indent)

(_
  [
    "constructor"
    "destructor"
    "function"
    "operator"
    "procedure"
  ] @anchor
  (modifier) @indent)

; A value in the lines after its name
(_
  [
    "="
    ":="
  ] @anchor
  value: (_) @indent)

(if_statement
  "if" @anchor
  condition: (_) @indent)

(while_statement
  "while" @anchor
  condition: (_) @indent)

(assignment
  _ @anchor
  right: (_) @indent)

; A body of one statement, in the line after then, else or do
((if_statement
  "then" @anchor
  consequence: (_) @indent)
  (#not-kind-eq? @indent "block"))

((if_statement
  "else" @anchor
  alternative: (_) @indent)
  (#not-kind-eq? @indent "block" "if_statement"))

((_
  "do" @anchor
  body: (_) @indent)
  (#not-kind-eq? @indent "block"))

(case_arm
  ":" @anchor
  body: (_) @indent)

; The one of the file closes nothing
("end" @outdent
  (#not-has-parent? @outdent "source_file"))

[
  "until"
  ")"
  "]"
  (except_clause)
  (finally_clause)
  (case_else)
  (except_else)
  (visibility)
] @outdent

(preproc_directive) @aside

[
  (asm_body)
  (comment)
  (string)
] @opaque
