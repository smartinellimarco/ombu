(function_definition
  body: (_) @function.inside) @function.around

(parameters
  ((parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(object
  "{"
  .
  ([
    (attribute
      value: (_) @entry.inside)
    (pair
      value: (_) @entry.inside)
  ]
    .
    ","? @entry.around) @entry.around)

((object
  "{"
  .
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)
  (#not-kind-eq? @entry.inside "attribute" "pair"))

(object
  ","
  .
  ([
    (attribute
      value: (_) @entry.inside)
    (pair
      value: (_) @entry.inside)
  ]
    .
    ","? @entry.around) @entry.around)

((object
  ","
  .
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)
  (#not-kind-eq? @entry.inside "attribute" "pair"))

(projection
  "{"
  .
  ([
    (attribute
      value: (_) @entry.inside)
    (pair
      value: (_) @entry.inside)
  ]
    .
    ","? @entry.around) @entry.around)

((projection
  "{"
  .
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)
  (#not-kind-eq? @entry.inside "attribute" "pair"))

(projection
  ","
  .
  ([
    (attribute
      value: (_) @entry.inside)
    (pair
      value: (_) @entry.inside)
  ]
    .
    ","? @entry.around) @entry.around)

((projection
  ","
  .
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)
  (#not-kind-eq? @entry.inside "attribute" "pair"))

(comment) @comment.inside

(comment)+ @comment.around
