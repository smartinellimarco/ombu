; inherits: cpp

(cbuffer_specifier
  body: (_) @class.inside) @class.around

(state_assignment
  value: (_) @entry.inside) @entry.around
