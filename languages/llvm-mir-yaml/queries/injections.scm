; inherits: yaml
; From Helix (MPL-2.0).

; The module, and then a document for each function
((document
  (block_node
    (block_scalar) @injection.content))
  (#offset! @injection.content 0 1 0 0)
  (#set! injection.language "llvm"))

((document
  (block_node
    (block_mapping
      (block_mapping_pair
        key: (flow_node) @_key
        value: (block_node
          (block_scalar) @injection.content)))))
  (#eq? @_key "body")
  (#offset! @injection.content 0 1 0 0)
  (#set! injection.language "llvm-mir"))
