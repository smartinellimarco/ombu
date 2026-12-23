; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

; What a rule asks, and what it does
[
  (assignment
    key: _ @keyword)
  (match
    key: _ @keyword)
]

(assignment
  key: "GOTO" @keyword.control)

(assignment
  key: "IMPORT" @keyword.control.import)

[
  (attribute)
  (kernel_param)
  (seclabel)
] @variable.other.member

(env_var) @variable

[
  (import_type)
  (run_type)
  (system_const)
] @constant.builtin

; Values
(value) @string

[
  (assignment
    key: "SYMLINK"
    (value) @string.special.path)
  (match
    key: [
      "DEVPATH"
      "SYMLINK"
      "TEST"
    ]
    (value) @string.special.path)
]

((assignment
  key: "MODE"
  (value) @constant.numeric.integer)
  (#match? @constant.numeric.integer "^\"[0-7]+\"$"))

(assignment
  key: [
    "GOTO"
    "LABEL"
  ]
  (value) @label)

(match
  (value
    (content
      (pattern) @string.regexp)))

(attribute
  (pattern) @string.regexp)

(match
  key: "PROGRAM"
  (value
    (content
      (pattern) @string)))

[
  (c_escape)
  "\\\""
] @constant.character.escape

[
  (number)
  (octal)
] @constant.numeric.integer

; %k and $kernel
[
  (fmt_sub
    _ @variable.builtin)
  (var_sub
    _ @variable.builtin)
]

[
  "$$"
  "%%"
] @constant.character.escape

[
  (fmt_sub
    (attribute) @variable.other.member)
  (var_sub
    (attribute) @variable.other.member)
]

[
  (fmt_sub
    (env_var) @variable)
  (var_sub
    (env_var) @variable)
]

[
  (fmt_sub
    (number) @constant.numeric.integer)
  (var_sub
    (number) @constant.numeric.integer)
]

; Signs
[
  (assignment_op)
  (match_op)
  "+"
] @operator

[
  (linebreak)
  ","
] @punctuation.delimiter

[
  "{"
  "}"
] @punctuation.bracket

[
  (fmt_sub
    [
      "{"
      "}"
    ] @punctuation.special)
  (var_sub
    [
      "{"
      "}"
    ] @punctuation.special)
]
