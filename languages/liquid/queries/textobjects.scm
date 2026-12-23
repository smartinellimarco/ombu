(filter_expression
  ":"
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(content_for_statement
  ((argument) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(form_statement
  ((argument) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(include_statement
  ((argument) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(render_statement
  ((argument) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(section_statement
  ((argument) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(include_statement
  (parameter) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
