; From Helix (MPL-2.0).

[
  (dataclass
    "{"
    .
    (_)+ @class.inside
    "}")
  (module
    "{"
    .
    (_)+ @class.inside
    "}")
] @class.around

(datatype
  (datatypeBranches) @class.inside) @class.around

[
  (charpred
    body: (_)? @function.inside)
  (classlessPredicate
    (body
      "{"
      .
      (_) @function.inside
      .
      "}")?)
  (memberPredicate
    (body
      "{"
      .
      (_) @function.inside
      .
      "}")?)
] @function.around

(classlessPredicate
  ((varDecl) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(memberPredicate
  ((varDecl) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(datatypeBranch
  ((varDecl) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(qualifiedRhs
  name: (_)
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(set_literal
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(line_comment) @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around

(qldoc) @comment.inside

(qldoc)+ @comment.around
