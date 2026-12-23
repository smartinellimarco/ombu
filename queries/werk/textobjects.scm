[
  (buildBlock
    (recipe
      "{"
      .
      (_)* @function.inside
      "}"))
  (taskBlock
    (recipe
      "{"
      .
      (_)* @function.inside
      "}"))
] @function.around

(let
  (exp) @entry.inside) @entry.around

(list
  ((exp) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
