(code_system
  name: (name)
  _* @class.inside) @class.around

(extension
  name: (name)
  _* @class.inside) @class.around

(instance
  name: (name)
  _* @class.inside) @class.around

(invariant
  name: (name)
  _* @class.inside) @class.around

(logical
  name: (name)
  _* @class.inside) @class.around

(mapping
  name: (name)
  _* @class.inside) @class.around

(profile
  name: (name)
  _* @class.inside) @class.around

(resource
  name: (name)
  _* @class.inside) @class.around

(value_set
  name: (name)
  _* @class.inside) @class.around

(rule_set
  name: (name)
  (parameters)?
  _* @function.inside) @function.around

(alias
  value: (_) @entry.inside) @entry.around

(assignment_rule
  "="
  .
  (_) @entry.inside) @entry.around

(metadata
  ":"
  .
  (_) @entry.inside) @entry.around

(item) @entry.inside @entry.around

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
