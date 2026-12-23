; From Helix (MPL-2.0).

(class
  body: (_)? @class.inside) @class.around

(module
  body: (_)? @class.inside) @class.around

(singleton_class
  body: (_)? @class.inside) @class.around

; Foo = Class.new do ... end
((call
  receiver: (constant) @_class
  method: (identifier) @_new
  block: (do_block
    body: (_) @class.inside)) @class.around
  (#any-of? @_class "Class" "Module" "Struct")
  (#eq? @_new "new"))

(method
  body: (_)? @function.inside) @function.around

(singleton_method
  body: (_)? @function.inside) @function.around

(do_block
  body: (_)? @function.inside) @function.around

(block
  body: (_)? @function.inside) @function.around

(method_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(block_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(lambda_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(pair
  value: (_) @entry.inside) @entry.around

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(string_array
  (_) @entry.inside @entry.around)

(symbol_array
  (_) @entry.inside @entry.around)

; RSpec's `it "..." do` and Minitest's `def test_a`
((call
  method: (identifier) @_it
  block: (do_block
    body: (_)? @test.inside)) @test.around
  (#any-of? @_it "example" "it" "scenario" "specify" "test"))

((method
  name: (identifier) @_name
  body: (_)? @test.inside) @test.around
  (#match? @_name "^test_"))

(comment) @comment.inside

(comment)+ @comment.around
