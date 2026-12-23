[
  (comparable_list)
  (function_expression)
  (group_by_clause)
  (order_by_clause)
  (select_clause)
  (subquery)
  (type_of_clause)
  (where_clause)
  (with_record_visibility_expression)
] @indent

; WHERE a = 1 AND (b = 2 OR c = 3): what is in the brackets has no node of its own
(_
  "(" @anchor
  .
  [
    (and_expression)
    (comparison_expression)
    (not_expression)
    (or_expression)
  ] @indent @extend)

(comparable_list
  ")" @outdent)

(function_expression
  ")" @outdent)

(subquery
  ")" @outdent)

(with_record_visibility_expression
  ")" @outdent)

[
  "END"
  (having_clause)
] @outdent
