; From nvim-treesitter (Apache-2.0).

(identifier) @variable

; Names

(field_identifier
  (identifier) @variable.other.member)

(field_identifier
  (dotted_identifier
    (identifier) @variable.other.member))

(field_list
  (identifier) @variable.other.member)

(field_list
  (dotted_identifier
    (identifier) @variable.other.member))

(type_of_clause
  (identifier) @variable.other.member)

(type_of_clause
  (dotted_identifier
    (identifier) @variable.other.member))

(using_lookup_clause
  lookup_field: (dotted_identifier
    (identifier) @variable.other.member))

(using_lookup_bind_expression
  field: (identifier) @variable.other.member)

(storage_identifier
  (identifier) @type)

(storage_identifier
  (dotted_identifier
    (identifier) @type))

(when_expression
  (identifier) @type)

(with_data_cat_filter
  .
  (identifier) @type)

(with_data_cat_filter
  (with_data_cat_filter_type)
  (identifier) @constant)

(_
  function_name: (identifier) @function.builtin)

(with_record_visibility_param
  [
    "maxDescriptorPerRecord"
    "supportsDelegates"
    "supportsDomains"
  ] @variable.parameter)

; Literals

(string_literal) @string

(int) @constant.numeric.integer

(decimal) @constant.numeric.float

(currency_literal) @constant.numeric.float

((currency_literal) @constant.numeric.integer
  (#not-match? @constant.numeric.integer "[.]"))

[
  (date)
  (date_time)
] @constant.numeric

(boolean) @constant.builtin.boolean

[
  (date_literal)
  (fields_type)
  (null_literal)
  (using_scope_type)
] @constant.builtin

; Keywords

[
  "AS"
  "ASC"
  "BIND"
  "DATA_CATEGORY"
  "DESC"
  "FOR"
  "FROM"
  "GROUP_BY"
  "HAVING"
  "LIMIT"
  "LOOKUP"
  "ListView"
  "NULLS_FIRST"
  "NULLS_LAST"
  "OFFSET"
  "ORDER_BY"
  "SCOPE"
  "SELECT"
  "Security_Enforced"
  "System_Mode"
  "UPDATE"
  "USING"
  "UserId"
  "User_Mode"
  "WHERE"
  "WITH"
  (for_type)
  (update_type)
] @keyword

[
  "ELSE"
  "END"
  "THEN"
  "TYPEOF"
  "WHEN"
] @keyword.control.conditional

[
  "AND"
  "LIKE"
  "NOT"
  "OR"
  (set_comparison_operator)
  (with_data_cat_filter_type)
] @keyword.operator

(fields_expression
  "FIELDS" @function.builtin)

"RecordVisibilityContext" @function.builtin

; Signs

[
  "!="
  "<"
  "<="
  "<>"
  "="
  ">"
  ">="
] @operator

[
  ","
  "."
  ":"
] @punctuation.delimiter

[
  "("
  ")"
] @punctuation.bracket
