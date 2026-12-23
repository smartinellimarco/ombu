(module
  body: (block
    _+ @class.inside)) @class.around

(class
  body: (block
    _+ @class.inside)) @class.around

(formal
  body: (block
    _+ @test.inside)) @test.around

(port
  type: (_) @parameter.inside) @parameter.around

(arguments
  (_) @parameter.inside @parameter.around)

(bundle_type
  (field) @entry.inside @entry.around)

(object
  (assignment) @entry.inside @entry.around)

(comment)+ @comment.inside @comment.around
