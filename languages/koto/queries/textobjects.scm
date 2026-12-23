; From Helix (MPL-2.0).

(function
  body: (_) @function.inside) @function.around

[
  (assign
    lhs: (meta
      (test))
    rhs: (function
      body: (_) @test.inside))
  (entry_block
    key: (meta
      (test))
    value: (function
      body: (_) @test.inside))
] @test.around

[
  (entry_block
    value: (_) @entry.inside)
  (entry_inline
    value: (_) @entry.inside)
] @entry.around

(args
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(call_args
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(tuple
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
