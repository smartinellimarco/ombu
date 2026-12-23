(section
  .
  [
    (h1)
    (h2)
    (h3)
    (h4)
    (h5)
    (h6)
  ]
  (_)* @class.inside) @class.around

(macro
  (macro_content) @function.inside) @function.around

(macro_param
  value: (_) @parameter.inside) @parameter.around
