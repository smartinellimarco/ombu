; inherits: hlsl

[
  (function_declaration
    body: (_) @function.inside)
  (deinit_declaration
    body: (_) @function.inside)
  (init_declaration
    body: (_) @function.inside)
  (accessor
    body: (_) @function.inside)
] @function.around

[
  (extension_specifier
    body: (_) @class.inside)
  (interface_specifier
    body: (_) @class.inside)
] @class.around
