; From Helix (MPL-2.0).

[
  (array)
  (class_definition)
  (constructor_definition)
  (dictionary)
  (enum_definition)
  (for_statement)
  (function_definition)
  (if_statement)
  (lambda)
  (match_statement)
  (pattern_section)
  (while_statement)
] @fold

(expression_statement
  (string) @fold)

; #region a … #endregion
(_
  (region_start) @fold
  .
  (_)* @fold
  .
  (region_end) @fold)

(comment)+ @fold
