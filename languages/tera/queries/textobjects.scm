; inherits: _jinja

(component_definition
  body: (_)? @function.inside) @function.around

(component_statement
  body: (_)? @class.inside) @class.around

(component
  [
    (attribute)
    (spread)
  ] @parameter.inside @parameter.around)
