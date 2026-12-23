(identifier) @variable

(type_identifier) @type

((type_identifier) @type.builtin
  (#any-of? @type.builtin
    "Analog" "AnyRef" "AsyncReset" "Bool" "Clock" "Double" "Fixed" "Inst" "Integer" "List" "Option" "Path"
    "Probe" "RWProbe" "Registry" "Reset" "SInt" "String" "UInt"))

; Definitions
(circuit
  name: (identifier) @namespace)

(module
  name: (identifier) @type)

(class
  name: (identifier) @type)

(type_alias
  name: (identifier) @type)

(domain
  name: (identifier) @type)

(domain_type
  "Domain" @type.builtin)

(option_declaration
  name: (identifier) @type.enum)

(option_declaration
  body: (block
    (identifier) @type.enum.variant))

(layer
  name: (identifier) @namespace)

(layer_block
  name: (path
    (identifier) @namespace))

(requirement
  (path
    (identifier) @namespace))

(generic_type
  (path
    (identifier) @namespace))

(formal
  name: (identifier) @function)

(formal
  module: (identifier) @type)

(instance
  module: (identifier) @type)

(instance_choice
  module: (identifier) @type)

(instance_choice
  option: (identifier) @type.enum)

(choice
  name: (identifier) @type.enum.variant)

(choice
  module: (identifier) @type)

(port
  name: (identifier) @variable.parameter)

(node
  name: (identifier) @constant)

; Fields
(field
  name: (identifier) @variable.other.member)

(memory_field
  name: (identifier) @variable.other.member)

((memory_field
  name: (identifier) @_name
  value: (type_identifier) @variable)
  (#any-of? @_name "reader" "readwriter" "writer"))

(assignment
  name: (identifier) @variable.other.member)

(member_expression
  member: (identifier) @variable.other.member)

(variant
  name: (identifier) @type.enum.variant)

(case
  pattern: (identifier) @type.enum.variant)

; Calls
(call
  function: (identifier) @function.builtin)

((call
  function: (identifier) @type.builtin)
  (#any-of? @type.builtin "Bool" "Double" "Integer" "List" "SInt" "String" "UInt" "Unknown"))

((call
  function: (enum_type)
  arguments: (arguments
    .
    (identifier) @type.enum.variant)))

"intrinsic" @function.builtin

(intrinsic
  name: (identifier) @function)

(command
  label: (identifier) @label)

((identifier) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "false" "true")
  (#has-parent? @constant.builtin.boolean arguments))

(option) @constant.builtin

; Literals
(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "^[+-]?[0-9]+(\\.|[eE])"))

(string) @string

; UInt<8>("hff")
((call
  function: (_) @_type
  arguments: (arguments
    (string) @constant.numeric.integer))
  (#match? @_type "^[SU]Int"))

(escape_sequence) @constant.character.escape

(info) @attribute

(annotations
  "%" @attribute)

; Keywords
[
  "FIRRTL"
  "circuit"
  "class"
  "cmem"
  "contract"
  "declgroup"
  "domain"
  "domains"
  "extclass"
  "extmodule"
  "formal"
  "group"
  "inst"
  "instchoice"
  "intmodule"
  "layer"
  "layerblock"
  "mem"
  "module"
  "mport"
  "node"
  "object"
  "of"
  "option"
  "reg"
  "registry"
  "regreset"
  "reset"
  "simulation"
  "smem"
  "type"
  "version"
  "wire"
  "with"
] @keyword

[
  "bind"
  "const"
  "enablelayer"
  "flip"
  "infer"
  "inline"
  "input"
  "knownlayer"
  "output"
  "parameter"
  "public"
  "rdwr"
  "read"
  "requires"
  "write"
] @keyword.storage.modifier

[
  "connect"
  "define"
  "domain_define"
  "invalid"
  "invalidate"
  "is"
  "propassert"
  "propassign"
  "registry_insert"
  "skip"
] @keyword.operator

[
  "else"
  "match"
  "when"
] @keyword.control.conditional

[
  "<-"
  "<="
  "="
  "=>"
  "?"
] @operator

[
  "("
  ")"
  "["
  "]"
  "{"
  "{|"
  "|}"
  "}"
] @punctuation.bracket

(generic_type
  [
    "<"
    ">"
  ] @punctuation.bracket)

(intrinsic
  [
    "<"
    ">"
  ] @punctuation.bracket)

[
  ","
  "."
  ":"
] @punctuation.delimiter

(comment) @comment.line
