; inherits: python
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; Definitions
[
  "checkpoint"
  "module"
  "rule"
  "subworkflow"
] @keyword.storage.type

(rule_definition
  name: (identifier) @type)

(module_definition
  name: (identifier) @namespace)

(rule_import
  [
    "as"
    "exclude"
    "from"
    "rule"
    "use"
    "with"
  ] @keyword.control.import)

(rule_import
  [
    rule: (identifier) @type
    excluded: (identifier) @type
    alias: (rule_pattern) @type
    module: (identifier) @namespace
  ])

; configfile: input:
(directive
  name: _ @keyword)

(directive
  tag: (identifier) @namespace)

(rule_body
  (directive
    name: _ @label))

(module_body
  (directive
    name: _ @label))

; The names of rules
((directive
  name: _ @_name
  arguments: (directive_arguments
    [
      (identifier) @type
      (comparison_operator
        (identifier) @type)
    ]))
  (#any-of? @_name "localrules" "ruleorder"))

((identifier) @variable.builtin
  (#any-of? @variable.builtin "checkpoints" "config" "gather" "rules" "scatter" "storage" "workflow")
  (#is-not? local))

; What a rule was given, in its strings and in its code
((identifier) @variable.builtin
  (#any-of? @variable.builtin
    "input" "jobid" "log" "output" "params" "resources" "rule" "snakemake" "threads" "wildcards")
  (#has-ancestor? @variable.builtin "rule_body")
  (#not-has-parent? @variable.builtin "attribute" "keyword_argument"))

((attribute
  object: (identifier) @variable.builtin)
  (#any-of? @variable.builtin
    "input" "jobid" "log" "output" "params" "resources" "rule" "snakemake" "threads" "wildcards")
  (#has-ancestor? @variable.builtin "rule_body"))

; "{sample,\d+}.txt"
(wildcard
  [
    "{"
    "}"
  ] @punctuation.special)

(wildcard
  "," @punctuation.delimiter)

(wildcard
  name: (identifier) @variable)

(wildcard
  (constraint) @string.regexp)
