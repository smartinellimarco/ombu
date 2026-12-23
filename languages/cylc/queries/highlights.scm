; From Helix (MPL-2.0).

; Sections
(section_name) @markup.heading

[
  (top_section
    name: _ @markup.heading)
  (graph_section
    name: _ @markup.heading)
  (runtime_section
    name: _ @markup.heading)
  (sub_section_1
    name: _ @markup.heading)
  (sub_section_2
    name: _ @markup.heading)
]

; Tasks, where they are defined and in the graph
(task_name) @function

(task_name
  (nametag) @function)

(task_parameter
  [
    "<"
    ">"
  ] @punctuation.bracket)

(task_parameter
  (nametag) @variable.parameter)

(task_output
  ":" @punctuation.delimiter)

(task_output
  (nametag) @label)

(task_output
  "?" @operator)

[
  (suicide_annotation)
  (xtrigger_annotation)
] @operator

[
  (graph_arrow)
  (graph_logical)
] @operator

(graph_parenthesis) @punctuation.bracket

; Settings
(key) @variable.other.member

(recurrence) @constant.numeric

(assignment_operator) @operator

[
  (multiline_string)
  (quoted_string)
  (unquoted_string)
] @string

(string_content) @string

[
  (multiline_graph_string
    [
      "\"\"\""
      "'''"
    ] @string)
  (quoted_graph_string
    [
      "\""
      "'"
    ] @string)
]

(boolean) @constant.builtin.boolean

(integer) @constant.numeric.integer

(datetime) @constant.numeric

(line_continuation) @constant.character.escape

; Files
(include_statement
  directive: _ @keyword.control.import
  path: _ @string.special.path)

; Jinja
(jinja2_shebang) @keyword.directive

(jinja2_comment) @comment.block

"," @punctuation.delimiter

[
  "["
  "[["
  "[[["
  "]"
  "]]"
  "]]]"
] @punctuation.bracket

(comment) @comment.line
