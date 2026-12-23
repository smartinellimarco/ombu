; From nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

; https://github.com/ranger/ranger/blob/38bb8901004b75a407ffee4b9e176bc0a436cb15/ranger/ext/rifle.py#L273-L282
((binary_condition_expression
  (binary_condition_identifier) @_condition
  (identifier) @injection.content)
  (#any-of? @_condition "ext" "match" "mime" "name" "path")
  (#set! injection.language "regex")
  (#set! injection.include-children))

((command_list
  (command) @injection.content)
  (#set! injection.language "bash")
  (#set! injection.include-children))
