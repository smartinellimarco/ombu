; From nvim-treesitter (Apache-2.0).

; Its comments at the end are of the next one
(block
  [
    "Hide"
    "Minimal"
    "Show"
  ] @fold
  ([
    (action)
    (condition)
    (continue)
  ] @fold
    .
    (comment)*)+)

(comment)+ @fold
