; inherits: tsrx

(component_expression
  body: (_) @function.inside) @function.around

(reactive_array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(reactive_object
  (shorthand_property_identifier) @entry.inside @entry.around)
