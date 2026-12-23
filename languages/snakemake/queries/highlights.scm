; inherits: python
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; Definitions
[
  "checkpoint"
  "module"
  "rule"
] @keyword.storage.type

[
  (checkpoint_definition
    name: (identifier) @type)
  (module_definition
    name: (identifier) @type)
  (rule_definition
    name: (identifier) @type)
]

(rule_import
  [
    "as"
    "exclude"
    "from"
    "rule"
    "use"
    "with"
  ] @keyword.control.import)

(rule_import_list
  (identifier) @type)

(rule_import
  module_name: (identifier) @namespace)

(rule_import
  alias: (as_pattern_target) @type)

(rule_inheritance
  [
    "as"
    "rule"
    "use"
    "with"
  ] @keyword.control.import)

; configfile: input:
(module
  (directive
    name: _ @keyword))

(_
  body: (_
    (directive
      name: _ @label)))

; "{input.a:q}"
(wildcard
  [
    "{"
    "}"
  ] @punctuation.special)

(wildcard
  (identifier) @variable)

(wildcard
  (flag) @constant.builtin)

((identifier) @variable.builtin
  (#any-of? @variable.builtin "checkpoints" "config" "gather" "rules" "scatter" "workflow"))

; What a rule was given, in its strings and in its code
([
  (wildcard
    (identifier) @variable.builtin)
  (wildcard
    (attribute
      object: (identifier) @variable.builtin))
  (wildcard
    (subscript
      value: (identifier) @variable.builtin))
]
  (#any-of? @variable.builtin "input"
    "jobid" "log" "output" "params" "resources" "rule" "threads" "wildcards"))

((identifier) @variable.builtin
  (#any-of? @variable.builtin "input"
    "jobid" "log" "output" "params" "resources" "rule" "threads" "wildcards")
  (#has-ancestor? @variable.builtin "directive")
  (#has-ancestor? @variable.builtin "block"))
