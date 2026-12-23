; From Helix (MPL-2.0).

(comment) @comment.inside

(comment)+ @comment.around

(block_mapping_pair
  value: (_) @entry.inside) @entry.around

(flow_mapping
  (flow_pair
    value: (_) @entry.inside) @entry.around)

(block_sequence_item
  (_) @entry.inside) @entry.around

(flow_sequence
  (flow_node) @entry.inside @entry.around)
