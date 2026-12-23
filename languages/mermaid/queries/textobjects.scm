[
  (diagram_class)
  (diagram_er)
  (diagram_flow)
  (diagram_gantt)
  (diagram_mindmap)
  (diagram_pie)
  (diagram_sequence)
  (diagram_state)
] @class.around

(class_stmt_class) @class.around

(flow_stmt_subgraph
  (flow_stmt_subgraph_inner) @class.inside) @class.around

(comment) @comment.inside

(comment)+ @comment.around
