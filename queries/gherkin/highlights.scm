[
  (background_kw)
  (examples_kw)
  (feature_kw)
  (rule_kw)
  (scenario_kw)
  (scenario_outline_kw)
] @keyword

[
  (and_kw)
  (but_kw)
  (given_kw)
  (then_kw)
  (when_kw)
  "* "
] @keyword.control

; What the parts are called
[
  (background_line
    (context) @markup.heading)
  (examples_line
    (context) @markup.heading)
  (feature_line
    (context) @markup.heading)
  (rule_line
    (context) @markup.heading)
  (scenario_line
    (context) @markup.heading)
  (scenario_outline_line
    (context) @markup.heading)
]

(tag) @attribute

(step_param) @variable.parameter

; What a step takes
(table_cell) @string

(table_head_row
  (table_col
    (table_cell) @variable.parameter))

(doc_string) @string

(media_type) @label

[
  "|"
  ":"
] @punctuation.delimiter

(comment) @comment.line

(language
  "language" @keyword.directive)

(language_name) @label
