; inherits: yaml
; From Helix (MPL-2.0).

; What the top level says of all the jobs
((document
  (block_node
    (block_mapping
      (block_mapping_pair
        key: (flow_node
          (plain_scalar
            (string_scalar) @keyword))))))
  (#any-of? @keyword "cache"
    "default" "include" "stages" "variables" "workflow" "image" "services" "before_script" "after_script"
    "pages" "spec"))

; The stages there always are
((block_mapping_pair
  key: (_) @_key
  value: [
    (flow_node
      (plain_scalar
        (string_scalar) @constant.builtin))
    (block_node
      (block_sequence
        (block_sequence_item
          (flow_node
            (plain_scalar
              (string_scalar) @constant.builtin)))))
  ])
  (#any-of? @_key "stage" "stages")
  (#any-of? @constant.builtin ".post" ".pre" "build" "deploy" "test"))

; variables:
;   NAME: value
((block_mapping_pair
  key: (_) @_key
  value: (block_node
    (block_mapping
      (block_mapping_pair
        key: (flow_node
          (plain_scalar
            (string_scalar) @variable))))))
  (#eq? @_key "variables"))
