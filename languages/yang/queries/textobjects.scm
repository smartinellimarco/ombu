[
  (module
    module_block: (_) @class.inside)
  (submodule
    submodule_block: (_) @class.inside)
] @class.around

(statement
  (statement_keyword
    [
      "augment"
      "case"
      "choice"
      "container"
      "grouping"
      "identity"
      "list"
      "typedef"
    ])
  (block) @class.inside) @class.around

(statement
  (statement_keyword
    [
      "action"
      "notification"
      "rpc"
    ])
  (block) @function.inside) @function.around

(statement
  (argument) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
