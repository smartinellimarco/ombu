; inherits: ecma,_typescript,_jsx

((component_declaration
  body: (_) @function.inside) @function.around
  (#not-has-parent? @function.around "export_statement"))

(export_statement
  declaration: (component_declaration
    body: (_) @function.inside)) @function.around

((hook_declaration
  body: (_) @function.inside) @function.around
  (#not-has-parent? @function.around "export_statement"))

(export_statement
  declaration: (hook_declaration
    body: (_) @function.inside)) @function.around

((record_declaration
  body: (_) @class.inside) @class.around
  (#not-has-parent? @class.around "export_statement"))

(export_statement
  declaration: (record_declaration
    body: (_) @class.inside)) @class.around

(opaque_type_declaration
  value: (_) @class.inside) @class.around

(match_case
  value: (_) @entry.inside) @entry.around
