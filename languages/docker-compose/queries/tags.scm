; The services, the volumes and the networks
((block_mapping_pair
  key: (_) @_key
  value: (block_node
    (block_mapping
      (block_mapping_pair
        key: (_) @name) @definition.module)))
  (#any-of? @_key "configs" "networks" "secrets" "services" "volumes"))
