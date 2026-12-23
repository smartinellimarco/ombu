[
  (ask_query)
  (construct_query)
  (delete_data)
  (delete_where)
  (describe_query)
  (insert_data)
  (modify)
  (select_query)
  (sub_select)
] @function.around

(where_clause
  (group_graph_pattern
    "{"
    _+ @function.inside
    "}"))

(arg_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(expression_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(property_list
  ((property
    (object_list) @entry.inside)
    .
    ";"? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
