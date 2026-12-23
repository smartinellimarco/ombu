; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

; Tables, columns and names given to them
(field
  table: (identifier) @type)

(field
  table: (identifier)
  name: (identifier) @variable.other.member)

[
  (from
    table_reference: (identifier) @type)
  (joins
    table: (term
      table_reference: (identifier) @type))
  (append
    table_reference: (identifier) @type)
]

[
  (assignment
    alias: (field
      name: (identifier) @variable.other.member))
  (_
    alias: (identifier) @variable.other.member)
]

(variable
  name: (identifier) @variable)

; Functions
[
  (function_call
    name: (identifier) @function)
  (function_definition
    name: (identifier) @function)
]

(function_definition
  (parameter
    (identifier) @variable.parameter))

[
  (keyword_average)
  (keyword_avg)
  (keyword_count)
  (keyword_count_distinct)
  (keyword_max)
  (keyword_min)
  (keyword_rank)
  (keyword_stddev)
  (keyword_sum)
] @function.builtin

; Literals
[
  (f_string)
  (literal_string)
  (s_string)
] @string

[
  (date)
  (time)
  (timestamp)
] @string.special

(integer) @constant.numeric.integer

(decimal_number) @constant.numeric.float

(decimal_number
  (integer) @constant.numeric.float)

[
  (keyword_false)
  (keyword_true)
] @constant.builtin.boolean

(keyword_null) @constant.builtin

(target) @constant.builtin

; Keywords
[
  (keyword_aggregate)
  (keyword_append)
  (keyword_derive)
  (keyword_expanding)
  (keyword_filter)
  (keyword_from)
  (keyword_from_text)
  (keyword_group)
  (keyword_intersect)
  (keyword_join)
  (keyword_remove)
  (keyword_rolling)
  (keyword_rows)
  (keyword_select)
  (keyword_sort)
  (keyword_take)
  (keyword_window)
] @keyword

(keyword_let) @keyword.storage.type

(keyword_case) @keyword.control.conditional

(keyword_loop) @keyword.control.repeat

[
  (keyword_prql)
  (keyword_target)
  (keyword_version)
] @keyword.directive

[
  (keyword_format)
  (keyword_side)
] @variable.parameter

[
  (keyword_csv)
  (keyword_full)
  (keyword_inner)
  (keyword_json)
  (keyword_left)
  (keyword_right)
] @constant.builtin

; Signs
[
  (bang)
  (direction)
  (pipe)
  "!="
  "&&"
  "*"
  "+"
  "-"
  "->"
  ".."
  "/"
  "//"
  "<"
  "<="
  "="
  "=="
  "=>"
  ">"
  ">="
  "??"
  "||"
  "~="
] @operator

[
  ","
  "."
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line
