[
  (declaration
    body: (_) @function.inside)
  (declaration
    (alternatives) @function.inside)
  (fun
    body: (_) @function.inside)
  (fun
    (alternatives) @function.inside)
] @function.around

[
  (declaration
    !body
    (where
      (fields) @class.inside))
  (inductive
    (constructors) @class.inside)
  (structure
    (fields) @class.inside)
] @class.around

([
  (braces)
  (list)
  (parens)
] @parameter.inside @parameter.around
  (#has-parent? @parameter.inside "command" "constructor" "declaration" "field" "fun" "inductive" "let" "structure"))

(fun
  [
    (anonymous)
    (hole)
    (identifier)
  ] @parameter.inside @parameter.around)

((let
  .
  (identifier) @_name
  (identifier) @parameter.inside @parameter.around)
  (#not-any-of? @_name "error" "ok" "some"))

(where
  (fields
    (field
      (identifier)
      (identifier) @parameter.inside @parameter.around)))

(application
  argument: (_) @parameter.inside @parameter.around)

[
  (alternative
    body: (_) @entry.inside)
  (field
    body: (_) @entry.inside)
  (constructor)
  (field)
] @entry.around

(anonymous
  ((term) @entry.inside
    .
    ","? @entry.around) @entry.around)

(list
  ((term) @entry.inside
    .
    ","? @entry.around) @entry.around)

(line_comment) @comment.inside

(line_comment)+ @comment.around

[
  (block_comment)
  (doc_comment)
  (module_doc)
] @comment.inside @comment.around
