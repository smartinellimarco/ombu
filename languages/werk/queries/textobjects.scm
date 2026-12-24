[
  (build_recipe
    body: (recipe
      "{"
      .
      (_)* @function.inside
      "}"))
  (task_recipe
    body: (recipe
      "{"
      .
      (_)* @function.inside
      "}"))
] @function.around

(let_statement
  value: (_) @entry.inside) @entry.around

(config_statement
  value: (_) @entry.inside) @entry.around

(default_statement
  value: (_) @entry.inside) @entry.around

(match_arm
  value: (_) @entry.inside) @entry.around

(list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
