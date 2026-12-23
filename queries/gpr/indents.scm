[
  (case_construction)
  (expression_list)
  (package_declaration
    "is")
  (project_declaration)
  (typed_string_declaration)
] @indent

; Until it has its end it goes on
(ERROR
  "is" @indent @extend)

(case_item) @indent @extend

[
  ")"
  "end"
] @outdent
