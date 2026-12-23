; A file of SQL is a list of statements, and one of them is what a function is elsewhere
(source_file
  [
    (alter_statement)
    (block)
    (command)
    (copy_statement)
    (create_index)
    (create_statement)
    (drop_statement)
    (query)
    (transaction)
    (utility_statement)
  ] @function.around)

(create_routine
  body: (block) @function.inside) @function.around

(create_routine
  (dollar_string
    (dollar_content) @function.inside)) @function.around

(routine
  body: (block) @function.inside) @function.around

(create_table
  (column_definitions) @class.inside) @class.around

(create_view) @class.around

(arguments
  ((term) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameters
  ((parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(group
  ((term) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(select_clause
  ((term) @entry.inside
    .
    ","? @entry.around) @entry.around)

(values_clause
  ((term) @entry.inside
    .
    ","? @entry.around) @entry.around)

(column_definitions
  ([
    (column_definition)
    (constraint)
  ] @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
