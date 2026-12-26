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

; The ones after a `WITH` go below it
((command
  !body) @indent
  (#not-match? @indent "^(?i)with\\b"))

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
] @indent)

((_
  condition: (_)
  .
  (comment)*
  .
  [
    (command)
    (query)
    (transaction)
  ]) @indent
  (#kind-eq? @indent "if_statement" "while_statement"))

; What is declared goes below the word that opens it
(create_routine
  [
    "as"
    "is"
  ] @anchor
  .
  (comment)*
  .
  (declarations) @indent)

(routine
  [
    "as"
    "is"
  ] @anchor
  .
  (comment)*
  .
  (declarations) @indent)

(block
  "declare" @anchor
  .
  (comment)*
  .
  (declarations) @indent)

[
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

; What is left open
; What a word opens, or a comma says there is more of
(_
  [
    ","
    "from"
    "group by"
    "having"
    "on"
    "order by"
    "returning"
    "select"
    "set"
    "using"
    "values"
    "where"
  ] @extend
  .)

([
  (create_routine
    [
      "as"
      "is"
    ] @indent @extend
    .)
  (term
    "is" @indent @extend
    .)
  (transaction
    "begin" @indent @extend
    .)
])

(ERROR
  [
    "begin"
    "case"
    "loop"
    "repeat"
  ] @opener) @indent @extend

(ERROR
  [
    "begin catch"
    "begin try"
  ] @opener) @indent @extend

(ERROR
  "if" @opener
  .
  (_)
  .
  "then") @indent @extend

(ERROR
  "then"
  "else" @outdent)

(ERROR
  [
    "if"
    "while"
  ] @opener
  .
  (_) @indent @extend)

(ERROR
  [
    "else"
    "from"
    "having"
    "is"
    "on"
    "returning"
    "select"
    "set"
    "then"
    "using"
    "values"
    "where"
  ] @indent @extend)

(ERROR
  [
    "group by"
    "order by"
  ] @indent @extend)

; What says only the name of what it is about has the rest one level in
((create_statement) @extend
  (#match? @extend "^(?i)create\\s+(or\\s+replace\\s+)?(policy|role|rule|schema|sequence|stage|type|user)\\b"))

((alter_statement) @extend
  (#match? @extend "^(?i)alter\\s+table\\b"))

((command) @extend
  (#match? @extend "^(?i)(declare|exec(ute)?\\s+[^\\s@]+)$"))

((insert_clause) @extend
  (#match? @extend "^(?i)insert(\\s+into)?\\s+\\S+$"))

((join_clause) @extend
  (#match? @extend "(?i)\\bjoin\\b")
  (#not-match? @extend "(?i)\\b(cross|natural|on|using)\\b"))

(ERROR
  "index" @opener
  .
  (_) .) @indent @extend

[
  (comment)
  (copy_data)
  (dollar_content)
  (string)
] @opaque
