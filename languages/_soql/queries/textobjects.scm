(subquery
  (soql_query_body) @function.inside) @function.around

(select_clause
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(field_list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(order_by_clause
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comparable_list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(function_expression
  "("
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)
