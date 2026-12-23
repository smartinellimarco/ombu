; From Helix (MPL-2.0).

((block_mapping_pair
  key: (_) @_key
  value: (block_node
    (block_mapping
      (block_mapping_pair
        key: (_) @name) @definition.function)))
  (#eq? @_key "jobs"))
