; inherits: yaml
; From Helix (MPL-2.0).

; https://woodpecker-ci.org/docs/usage/workflow-syntax
((document
  (block_node
    (block_mapping
      (block_mapping_pair
        key: (flow_node
          (plain_scalar
            (string_scalar) @keyword))))))
  (#any-of? @keyword "clone"
    "depends_on" "labels" "matrix" "runs_on" "services" "skip_clone" "steps" "variables" "when" "workspace"))
