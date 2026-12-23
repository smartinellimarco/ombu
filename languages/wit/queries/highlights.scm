; From nvim-treesitter (Apache-2.0).

; Names
(decl_head
  (id) @namespace)

(interface_item
  name: (id) @namespace)

(world_item
  name: (id) @namespace)

(use_path
  (id) @namespace)

(toplevel_use_item
  alias: (id) @namespace)

(import_item
  name: (id) @namespace)

(export_item
  name: (id) @namespace)

(import_item
  name: (id) @function
  (extern_type
    (func_type)))

(export_item
  name: (id) @function
  (extern_type
    (func_type)))

(use_names_item
  (id) @type)

(alias_item
  (id) @type)

(include_names_item
  (id) @namespace)

(ty
  (id) @type)

(handle
  (id) @type)

(type_item
  alias: (id) @type)

(record_item
  name: (id) @type)

(flags_items
  name: (id) @type)

(variant_items
  name: (id) @type)

(enum_items
  name: (id) @type)

(resource_item
  name: (id) @type)

(func_item
  name: (id) @function)

(resource_method
  name: (id) @function.method)

(resource_method
  (func_item
    name: (id) @function.method))

(resource_method
  "constructor" @constructor)

(named_type
  name: (id) @variable.parameter)

(record_field
  name: (id) @variable.other.member)

(flags_field) @constant

(variant_case
  name: (id) @type.enum.variant)

(enum_case) @type.enum.variant

[
  "bool"
  "borrow"
  "char"
  "f32"
  "f64"
  "future"
  "list"
  "map"
  "option"
  "own"
  "result"
  "s16"
  "s32"
  "s64"
  "s8"
  "stream"
  "string"
  "tuple"
  "u16"
  "u32"
  "u64"
  "u8"
] @type.builtin

(map
  key: (kt) @type.builtin)

(result
  "_" @type.builtin)

; Literals and comments
(uint) @constant.numeric.integer

(version) @constant.numeric

(string_literal) @string

(line_comment) @comment.line

(block_comment) @comment.block

(line_comment
  (doc_comment)) @comment.line.documentation

(block_comment
  (doc_comment)) @comment.block.documentation

; Gates
(since_gate
  [
    "@"
    "since"
  ] @attribute)

(unstable_gate
  [
    "@"
    "unstable"
  ] @attribute)

(deprecated_gate
  [
    "@"
    "deprecated"
  ] @attribute)

(external_id
  [
    "@"
    "external-id"
  ] @attribute)

(since_gate
  "version" @variable.parameter)

(deprecated_gate
  "version" @variable.parameter)

(unstable_gate
  "feature" @variable.parameter)

(unstable_gate
  feature: (id) @constant)

; Keywords
[
  "func"
  "get"
  "set"
] @keyword.function

[
  "enum"
  "flags"
  "interface"
  "package"
  "record"
  "resource"
  "type"
  "variant"
  "world"
] @keyword.storage.type

[
  "async"
  "static"
] @keyword.storage.modifier

[
  "as"
  "export"
  "import"
  "include"
  "use"
  "with"
] @keyword.control.import

; Signs
[
  "->"
  "="
] @operator

[
  ","
  "."
  "/"
  ":"
  ";"
] @punctuation.delimiter

(use_path
  "@" @punctuation.delimiter)

(decl_head
  "@" @punctuation.delimiter)

[
  "("
  ")"
  "<"
  ">"
  "{"
  "}"
] @punctuation.bracket

(line_comment
  "/" @comment.line.documentation)
