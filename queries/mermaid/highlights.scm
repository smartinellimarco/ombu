; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  "activate"
  "actor"
  "alt"
  "and"
  "as"
  "autonumber"
  "axisformat"
  "class"
  "classDiagram"
  "classDiagram-v2"
  "dateformat"
  "deactivate"
  "details"
  "direction"
  "else"
  "end"
  "erdiagram"
  "excludes"
  "flowchart"
  "gantt"
  "includes"
  "inclusiveenddates"
  "link"
  "links"
  "loop"
  "opt"
  "over"
  "par"
  "participant"
  "pie"
  "properties"
  "rect"
  "section"
  "sequenceDiagram"
  "showdata"
  "stateDiagram"
  "stateDiagram-v2"
  "subgraph"
  "title"
  "todaymarker"
  "topaxis"
  "hide empty description"
  "note "
  "state "
  (note_placement_left)
  (note_placement_right)
  (sequence_stmt_autonumber)
] @keyword

[
  (direction_bt)
  (direction_lr)
  (direction_rl)
  (direction_tb)
  (flowchart_direction_bt)
  (flowchart_direction_lr)
  (flowchart_direction_rl)
  (flowchart_direction_tb)
] @constant.builtin

; What is drawn
[
  (flow_vertex_id)
  (sequence_actor)
  (state_id)
  (state_name)
] @variable

[
  (class_name)
  (class_generics)
  (er_attribute_type)
] @type

(er_entity_name) @type

(er_attribute_name) @variable.other.member

(class_method_line) @variable.other.member

[
  (class_annotation_line)
  (class_stmt_annotation)
  (state_annotation_choice)
  (state_annotation_fork)
  (state_annotation_join)
] @attribute

[
  (er_attribute_key_type_fk)
  (er_attribute_key_type_pk)
] @keyword.storage.modifier

[
  (class_visibility_internal)
  (class_visibility_private)
  (class_visibility_protected)
  (class_visibility_public)
] @keyword.storage.modifier

(gantt_task_text) @variable

; What is read
[
  (class_label)
  (er_attribute_comment)
  (er_role)
  (flow_arrow_text)
  (flow_text_literal)
  (flow_text_quoted)
  (flow_vertex_text)
  (gantt_task_data)
  (note_content)
  (pie_label)
  (sequence_alias)
  (sequence_text)
  (state_description)
  (state_note)
] @string

[
  (gantt_title)
  (gantt_section)
  (pie_title)
] @markup.heading

[
  (gantt_axis_format)
  (gantt_date_format)
  (gantt_end_dates)
  (gantt_excludes)
  (gantt_includes)
  (gantt_today_marker)
] @string.special

(pie_value) @constant.numeric

; Arrows
[
  (class_linetype_dotted)
  (class_linetype_solid)
  (class_reltype_aggregation)
  (class_reltype_composition)
  (class_reltype_dependency)
  (class_reltype_extension)
  (dotted_arrow)
  (dotted_cross)
  (dotted_open_arrow)
  (dotted_point)
  (er_cardinarity_one_or_more)
  (er_cardinarity_only_one)
  (er_cardinarity_zero_or_more)
  (er_cardinarity_zero_or_one)
  (er_reltype_identifying)
  (er_reltype_non_identifying)
  (flow_link_arrow)
  (flow_link_arrow_start)
  (sequence_signal_minus_sign)
  (sequence_signal_plus_sign)
  (solid_arrow)
  (solid_cross)
  (solid_open_arrow)
  (solid_point)
  (state_arrow)
  (state_division)
] @operator

[
  ":"
  ","
  ";"
] @punctuation.delimiter

(flow_node
  "&" @operator)

; Shapes
[
  "("
  ")"
  "{"
  "}"
] @punctuation.bracket

(flow_link_arrowtext
  "|" @punctuation.bracket)

[
  (flow_vertex_circle
    [
      "(("
      "))"
    ] @punctuation.bracket)
  (flow_vertex_cylinder
    [
      "[("
      ")]"
    ] @punctuation.bracket)
  (flow_vertex_ellipse
    [
      "(-"
      "-)"
    ] @punctuation.bracket)
  (flow_vertex_hexagon
    [
      "{{"
      "}}"
    ] @punctuation.bracket)
  (flow_vertex_inv_trapezoid
    [
      "[\\"
      "/]"
    ] @punctuation.bracket)
  (flow_vertex_leanleft
    [
      "[\\"
      "\\]"
    ] @punctuation.bracket)
  (flow_vertex_leanright
    [
      "[/"
      "/]"
    ] @punctuation.bracket)
  (flow_vertex_odd
    [
      ">"
      "]"
    ] @punctuation.bracket)
  (flow_vertex_rect
    [
      "[|"
      "|]"
    ] @punctuation.bracket)
  (flow_vertex_square
    [
      "["
      "]"
    ] @punctuation.bracket)
  (flow_vertex_stadium
    [
      "(["
      "])"
    ] @punctuation.bracket)
  (flow_vertex_subroutine
    [
      "[["
      "]]"
    ] @punctuation.bracket)
  (flow_vertex_trapezoid
    [
      "[/"
      "\\]"
    ] @punctuation.bracket)
  (flow_stmt_subgraph
    [
      "["
      "]"
    ] @punctuation.bracket)
]

; Mind maps
(mmap_node_id) @variable

[
  (mmap_markdown)
  (mmap_text)
] @string

[
  (mmap_class)
  (mmap_icon)
] @attribute

[
  (mmap_node_bang
    [
      "))"
      "(("
    ] @punctuation.bracket)
  (mmap_node_circle
    [
      "(("
      "))"
    ] @punctuation.bracket)
  (mmap_node_cloud
    [
      ")"
      "("
    ] @punctuation.bracket)
  (mmap_node_hexagon
    [
      "{{"
      "}}"
    ] @punctuation.bracket)
  (mmap_node_rounded
    [
      "("
      ")"
    ] @punctuation.bracket)
  (mmap_node_square
    [
      "["
      "]"
    ] @punctuation.bracket)
]

(cardinality) @string

[
  (arg_directive)
  (directive)
  (type_directive)
] @keyword.directive

(annotation) @attribute

(comment) @comment.line
