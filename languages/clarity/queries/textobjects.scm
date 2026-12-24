; From Helix (MPL-2.0).

[
  (private_function
    (function_signature)
    (_)+ @function.inside)
  (public_function
    (function_signature)
    (_)+ @function.inside)
  (read_only_function
    (function_signature)
    (_)+ @function.inside)
] @function.around

(trait_definition
  (trait_functions
    (_)* @class.inside)) @class.around

(function_parameter) @parameter.inside @parameter.around

[
  (constant_definition
    (identifier)
    .
    (_) @entry.inside)
  (local_binding
    (identifier)
    .
    (_) @entry.inside)
] @entry.around

(comment) @comment.inside

(comment)+ @comment.around
