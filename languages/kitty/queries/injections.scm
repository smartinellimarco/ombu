; From nvim-treesitter (Apache-2.0).

(comment
  (comment_content) @injection.content
  (#set! injection.language "comment"))

; Commands
([
  (launch
    command: (string) @injection.content)
  (notification_action
    command: (string) @injection.content)
  (scrollback_pager
    command: (string) @injection.content)
]
  (#set! injection.language "bash"))

(filter_element
  (pattern) @injection.content
  (#set! injection.language "regex"))
