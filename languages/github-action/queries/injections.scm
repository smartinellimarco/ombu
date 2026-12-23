; inherits: yaml
; From Helix (MPL-2.0).

; actions/github-script takes JavaScript
((block_mapping
  (block_mapping_pair
    key: (flow_node) @_uses
    value: (flow_node) @_action)
  (block_mapping_pair
    key: (flow_node) @_with
    value: (block_node
      (block_mapping
        (block_mapping_pair
          key: (flow_node) @_script
          value: (flow_node
            (plain_scalar
              (string_scalar) @injection.content)))))))
  (#eq? @_uses "uses")
  (#match? @_action "^actions/github-script")
  (#eq? @_with "with")
  (#eq? @_script "script")
  (#set! injection.language "javascript"))

((block_mapping
  (block_mapping_pair
    key: (flow_node) @_uses
    value: (flow_node) @_action)
  (block_mapping_pair
    key: (flow_node) @_with
    value: (block_node
      (block_mapping
        (block_mapping_pair
          key: (flow_node) @_script
          value: (block_node
            (block_scalar) @injection.content))))))
  (#eq? @_uses "uses")
  (#match? @_action "^actions/github-script")
  (#eq? @_with "with")
  (#eq? @_script "script")
  (#offset! @injection.content 1 -1000 0 0)
  (#set! injection.language "javascript"))

; A step that says its shell, above or below what it runs
((block_mapping
  (block_mapping_pair
    key: (flow_node) @_run
    value: (block_node
      (block_scalar) @injection.content))
  (block_mapping_pair
    key: (flow_node) @_shell
    value: (flow_node
      (plain_scalar
        (string_scalar) @injection.language))))
  (#eq? @_run "run")
  (#eq? @_shell "shell")
  (#any-of? @injection.language "bash" "cmd" "node" "perl" "powershell" "pwsh" "python" "sh")
  (#offset! @injection.content 1 -1000 0 0))

((block_mapping
  (block_mapping_pair
    key: (flow_node) @_shell
    value: (flow_node
      (plain_scalar
        (string_scalar) @injection.language)))
  (block_mapping_pair
    key: (flow_node) @_run
    value: (block_node
      (block_scalar) @injection.content)))
  (#eq? @_run "run")
  (#eq? @_shell "shell")
  (#any-of? @injection.language "bash" "cmd" "node" "perl" "powershell" "pwsh" "python" "sh")
  (#offset! @injection.content 1 -1000 0 0))
