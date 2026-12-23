; From Helix (MPL-2.0).

; A job is what has a stage or a script
((document
  (block_node
    (block_mapping
      (block_mapping_pair
        key: (_) @name
        value: (block_node
          (block_mapping
            (block_mapping_pair
              key: (_) @_key)))) @definition.function)))
  (#any-of? @_key "extends" "script" "stage" "trigger"))

((block_mapping_pair
  key: (_) @_key
  value: (block_node
    (block_mapping
      (block_mapping_pair
        key: (_) @name) @definition.constant)))
  (#eq? @_key "variables"))
