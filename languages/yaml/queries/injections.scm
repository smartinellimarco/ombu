; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

; What the CI services and Taskfile give to the shell, on the line, below it, or as a list
(block_mapping_pair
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
  ]
  (#any-of? @_key
    "after_script" "before_script" "cmd" "cmds" "command" "commands" "run" "script" "sh")
  (#set! injection.language "bash"))

(block_mapping_pair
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
  ]
  (#any-of? @_key
    "after_script" "before_script" "cmd" "cmds" "command" "commands" "run" "script" "sh")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "bash"))

; A block opens on the line below its `|`, which can say more than that
(block_mapping_pair
  key: (flow_node) @_key
  value: [
    (block_node
      (block_scalar) @injection.content)
    (block_node
      (block_sequence
        (block_sequence_item
          (block_node
            (block_scalar) @injection.content))))
  ]
  (#any-of? @_key
    "after_script" "before_script" "cmd" "cmds" "command" "commands" "run" "script" "sh")
  (#offset! @injection.content 1 -1000 0 0)
  (#set! injection.language "bash"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))

; What a template puts in on a line of its own is no name here
((stream)
  (#set! injection.alone "break"))
