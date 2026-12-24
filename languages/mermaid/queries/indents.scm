[
  (agentflow_diagram)
  (architecture_diagram)
  (block_diagram)
  (class_diagram)
  (cynefin_diagram)
  (er_diagram)
  (flowchart_diagram)
  (gantt_diagram)
  (git_diagram)
  (info_diagram)
  (ishikawa_diagram)
  (journey_diagram)
  (mindmap_diagram)
  (packet_diagram)
  (pie_diagram)
  (quadrant_diagram)
  (radar_diagram)
  (requirement_diagram)
  (sequence_diagram)
  (state_diagram)
  (timeline_diagram)
  (tree_view_diagram)
  (treemap_diagram)
  (usecase_diagram)
  (venn_diagram)
  (xy_diagram)
  (zenuml_diagram)
] @indent @extend

[
  (domain)
  (section)
  (subtree)
] @indent @extend

(set
  (venn_text)) @extend

; 2004 : Facebook
;      : Google
(period
  .
  (text)
  .
  ":" @anchor) @align

[
  (arguments)
  (block)
  (class_body)
  (curve)
  (data)
  (data_block)
  (description)
  (embedded_diagram)
  (entity_body)
  (fragment)
  (list)
  (pipeline)
  (rule)
  (set)
  (state_note)
  (subgraph)
] @indent

(branch
  [
    "and"
    "else"
    "option"
  ] @outdent)

[
  "]"
  "end note"
  "end"
  "}"
] @outdent

(arguments
  ")" @outdent)

; What is left open
(ERROR
  [
    "agentflow"
    "alt"
    "block"
    "box"
    "break"
    "classDiagram"
    "critical"
    "erDiagram"
    "flow"
    "flowchart"
    "flowchart-elk"
    "global"
    "graph"
    "loop"
    "opt"
    "par"
    "par_over"
    "rect"
    "requirementDiagram"
    "sequenceDiagram"
    "stateDiagram"
    "stateDiagram-v2"
    "subgraph"
    "swimlane"
    "systemBoundary"
    "usecase"
    "zenuml"
  ] @opener) @indent @extend

(ERROR
  [
    "and"
    "else"
    "option"
  ] @outdent)

[
  (comment)
  (directive)
  (markdown_string)
  (string)
] @opaque
