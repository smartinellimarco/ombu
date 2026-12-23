; inherits: _soql,_sosl

(method_declaration
  body: (_)? @function.inside) @function.around

(constructor_declaration
  body: (_) @function.inside) @function.around

(accessor_declaration
  body: (_) @function.inside) @function.around

(trigger_declaration
  body: (_) @function.inside) @function.around

(class_declaration
  body: (_) @class.inside) @class.around

(interface_declaration
  body: (_) @class.inside) @class.around

(enum_declaration
  body: (_) @class.inside) @class.around

(formal_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(type_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(type_arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array_initializer
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(map_initializer
  ((map_key_initializer
    (_)
    "=>"
    (_) @entry.inside)
    .
    ","? @entry.around) @entry.around)

(enum_body
  ((enum_constant) @entry.inside
    .
    ","? @entry.around) @entry.around)

(annotation_key_value
  value: (_) @entry.inside) @entry.around

; @isTest and testMethod
((method_declaration
  (modifiers
    (annotation
      name: (identifier) @_annotation))
  body: (_)? @test.inside) @test.around
  (#match? @_annotation "^(?i:isTest)$"))

(method_declaration
  (modifiers
    (modifier
      (testMethod)))
  body: (_)? @test.inside) @test.around

(line_comment) @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around
