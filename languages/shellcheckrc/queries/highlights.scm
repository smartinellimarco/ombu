; From Helix (MPL-2.0).

[
  "disable"
  "enable"
  "extended-analysis"
  "external-sources"
  "shell"
  "source"
  "source-path"
] @variable.other.member

; Values
(string) @string

(identifier) @label

(source_directive
  (identifier) @string.special.path)

(source_path_directive
  (identifier) @string.special.path)

[
  (source_directive
    (string) @string.special.path)
  (source_path_directive
    (string) @string.special.path)
]

((identifier) @variable.builtin
  (#eq? @variable.builtin "SCRIPTDIR"))

(all) @constant.builtin

(boolean) @constant.builtin.boolean

(shell) @constant.builtin

(rule_id) @constant.numeric.integer

"=" @operator

(rule_id_range
  "-" @operator)

"," @punctuation.delimiter

(comment) @comment.line
