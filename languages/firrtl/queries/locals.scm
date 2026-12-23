; From nvim-treesitter (Apache-2.0).

[
  (class)
  (else_clause)
  (layer_block)
  (module)
  (source_file)
  (when)
] @local.scope

(module
  name: (identifier) @local.definition.type)

(class
  name: (identifier) @local.definition.type)

(port
  name: (identifier) @local.definition.variable.parameter)

(node
  name: (identifier) @local.definition.constant)

(wire
  name: (identifier) @local.definition.variable)

(register
  name: (identifier) @local.definition.variable)

(memory
  name: (identifier) @local.definition.variable)

(memory_port
  name: (identifier) @local.definition.variable)

(instance
  name: (identifier) @local.definition.variable)

(case
  name: (identifier) @local.definition.variable)

(identifier) @local.reference
