; From Helix (MPL-2.0).

; - name: build
((block_mapping_pair
  key: (_) @_key
  value: (block_node
    (block_sequence
      (block_sequence_item
        (block_node
          (block_mapping
            (block_mapping_pair
              key: (_) @_name
              value: (_) @name)))) @definition.function)))
  (#any-of? @_key "services" "steps")
  (#eq? @_name "name"))

; build:
((block_mapping_pair
  key: (_) @_key
  value: (block_node
    (block_mapping
      (block_mapping_pair
        key: (_) @name) @definition.function)))
  (#any-of? @_key "services" "steps"))
