; From nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

(label_matcher
  [
    "!~"
    "=~"
  ]
  (label_value) @injection.content
  (#set! injection.language "regex")
  (#offset! @injection.content 0 1 0 -1))
