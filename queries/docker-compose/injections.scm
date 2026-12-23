; inherits: yaml
((block_mapping_pair
  key: (flow_node) @_key
  value: (flow_node
    (plain_scalar
      (string_scalar) @injection.content)))
  (#any-of? @_key "dockerfile_inline")
  (#set! injection.language "dockerfile"))

((block_mapping_pair
  key: (flow_node) @_key
  value: (flow_node
    [
      (double_quote_scalar)
      (single_quote_scalar)
    ] @injection.content))
  (#any-of? @_key "dockerfile_inline")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "dockerfile"))

((block_mapping_pair
  key: (flow_node) @_key
  value: (block_node
    (block_scalar) @injection.content))
  (#any-of? @_key "dockerfile_inline")
  (#offset! @injection.content 1 -1000 0 0)
  (#set! injection.language "dockerfile"))

; test: ["CMD-SHELL", "curl …"]
((flow_sequence
  .
  (flow_node
    (_) @_first)
  .
  (flow_node
    [
      (double_quote_scalar)
      (single_quote_scalar)
    ] @injection.content))
  (#match? @_first "^[\"']CMD-SHELL[\"']$")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "bash"))
