; From Helix (MPL-2.0).

[
  (graph_section)
  (runtime_section)
  (sub_section_1)
  (sub_section_2)
  (task_section)
  (top_section)
] @indent @extend

[
  (multiline_graph_string)
  (multiline_string)
] @indent

[
  (multiline_graph_string
    quotes_close: _ @outdent)
  (multiline_string
    quotes_close: _ @outdent)
]

(line_continuation) @indent.always

(multiline_string) @opaque

; What is left open
(ERROR
  "\"\"\"" @indent @extend .)
