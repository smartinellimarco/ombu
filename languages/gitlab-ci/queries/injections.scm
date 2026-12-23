; inherits: yaml
; From Helix (MPL-2.0).

((block_mapping_pair
  key: (flow_node) @_key
  value: [
    (flow_node
      (plain_scalar
        (string_scalar) @injection.content))
    (block_node
      (block_sequence
        (block_sequence_item
          (flow_node
            (plain_scalar
              (string_scalar) @injection.content)))))
  ])
  (#any-of? @_key "entrypoint" "pre_get_sources_script")
  (#set! injection.language "bash"))

((block_mapping_pair
  key: (flow_node) @_key
  value: [
    (flow_node
      [
        (double_quote_scalar)
        (single_quote_scalar)
      ] @injection.content)
    (block_node
      (block_sequence
        (block_sequence_item
          (flow_node
            [
              (double_quote_scalar)
              (single_quote_scalar)
            ] @injection.content))))
  ])
  (#any-of? @_key "entrypoint" "pre_get_sources_script")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "bash"))

((block_mapping_pair
  key: (flow_node) @_key
  value: [
    (block_node
      (block_scalar) @injection.content)
    (block_node
      (block_sequence
        (block_sequence_item
          (block_node
            (block_scalar) @injection.content))))
  ])
  (#any-of? @_key "entrypoint" "pre_get_sources_script")
  (#offset! @injection.content 1 -1000 0 0)
  (#set! injection.language "bash"))

; https://docs.gitlab.com/ci/yaml/#specinputsregex
((block_mapping_pair
  key: (flow_node) @_key
  value: (flow_node
    (plain_scalar
      (string_scalar) @injection.content)))
  (#any-of? @_key "coverage" "regex")
  (#set! injection.language "regex"))

((block_mapping_pair
  key: (flow_node) @_key
  value: (flow_node
    [
      (double_quote_scalar)
      (single_quote_scalar)
    ] @injection.content))
  (#any-of? @_key "coverage" "regex")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))
