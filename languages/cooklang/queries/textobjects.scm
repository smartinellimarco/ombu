[
  (cookware
    (amount)? @entry.inside)
  (ingredient
    (amount)? @entry.inside)
  (timer
    (amount)? @entry.inside)
] @entry.around

[
  (block_comment)
  (comment)
] @comment.inside

[
  (block_comment)
  (comment)
]+ @comment.around
