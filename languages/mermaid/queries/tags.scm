(class_stmt_class
  .
  (class_name) @name) @definition.class

(er_stmt_entity_block
  .
  (er_entity_name) @name) @definition.class

(flow_stmt_subgraph
  .
  (flow_vertex_text) @name) @definition.module

(state_stmt_composite
  .
  (state_name) @name) @definition.module
