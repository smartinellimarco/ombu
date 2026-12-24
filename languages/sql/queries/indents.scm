[
  (alter_statement
    !body)
  (arguments)
  (array)
  (block)
  (case_expression)
  (case_statement)
  (column_definition)
  (column_definitions)
  (command
    !body)
  (constraint)
  (create_index)
  (create_statement
    !body)
  (declaration)
  (delete_clause)
  (drop_statement)
  (exception_handler)
  (for_statement)
  (from_clause)
  (group)
  (group_clause)
  (having_clause)
  (index)
  (insert_clause)
  (into_clause)
  (join_clause)
  (limit_clause)
  (loop_statement)
  (merge_clause)
  (option_clause)
  (order_clause)
  (parameters)
  (partition_clause)
  (qualify_clause)
  (repeat_statement)
  (returning_clause)
  (rule_actions)
  (select_clause)
  (set_clause)
  (struct)
  (update_clause)
  (using_clause)
  (utility_statement)
  (values_clause)
  (when_branch)
  (when_clause)
  (where_clause)
  (window_clause)
  (with_option)
] @indent

(if_statement
  "then") @indent

(elseif_clause) @indent

(while_statement
  [
    "do"
    "loop"
  ]) @indent

; `IF a` and `WHILE a` of Transact-SQL, with a statement and no `BEGIN`
([
  (else_clause
    [
      (command)
      (query)
      (transaction)
    ])
  (if_statement
    condition: (_)
    .
    [
      (command)
      (query)
      (transaction)
    ])
  (while_statement
    condition: (_)
    .
    [
      (command)
      (query)
      (transaction)
    ])
] @indent)

; What is declared goes below the word that opens it
(create_routine
  [
    "as"
    "is"
  ] @anchor
  .
  (declarations) @indent)

(routine
  [
    "as"
    "is"
  ] @anchor
  .
  (declarations) @indent)

(block
  "declare" @anchor
  .
  (declarations) @indent)

[
  ")"
  "]"
  "elseif"
  "elsif"
  "else if"
  "end case"
  "end catch"
  "end for"
  "end if"
  "end loop"
  "end repeat"
  "end try"
  "end while"
  "exception"
  "until"
  "}"
] @outdent

; The one of a package closes nothing that is one level in
(block
  "end" @outdent)

(case_expression
  "end" @outdent)

(if_statement
  "end" @outdent)

(if_statement
  "then"
  (else_clause
    "else" @outdent))

(if_statement
  condition: (_)
  .
  [
    (command)
    (query)
    (transaction)
  ]
  (else_clause
    "else" @outdent))

(case_statement
  (else_clause) @indent)

; `DO $$ … $$`
(command
  (term
    (dollar_string
      (dollar_tag) @outdent .)))

[
  (comment)
  (copy_data)
  (dollar_content)
  (string)
] @opaque
