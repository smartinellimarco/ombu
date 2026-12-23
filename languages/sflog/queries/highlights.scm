; From nvim-treesitter (Apache-2.0).

(version) @constant

(component) @variable.other.member

(log_level) @constant.builtin

"Execute Anonymous:" @keyword

(time) @constant.numeric

(number) @constant.numeric.integer

(event_identifier
  (identifier) @keyword)

((event_identifier
  (identifier) @keyword.control.exception)
  (#any-of? @keyword.control.exception "EXCEPTION_THROWN" "FATAL_ERROR"))

"EXTERNAL" @constant.builtin

(namespace) @namespace

(record) @string

(event_detail_value) @string

((event_detail_value) @constant.builtin
  (#any-of? @constant.builtin "DEBUG" "ERROR" "FINE" "FINER" "FINEST" "INFO" "WARN"))

(limit
  name: (identifier) @variable.other.member)

"out of" @keyword.operator

[
  (skipped)
  (warning)
] @warning

[
  "("
  ")"
  ")|"
  "]"
  "|("
  "|["
] @punctuation.bracket

[
  ","
  ":"
  ";"
  "|"
] @punctuation.delimiter
