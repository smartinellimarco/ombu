; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  "ADD"
  "ARG"
  "AS"
  "CMD"
  "COPY"
  "CROSS_BUILD"
  "ENTRYPOINT"
  "ENV"
  "EXPOSE"
  "FROM"
  "HEALTHCHECK"
  "LABEL"
  "MAINTAINER"
  "NONE"
  "ONBUILD"
  "RUN"
  "SHELL"
  "STOPSIGNAL"
  "USER"
  "VOLUME"
  "WORKDIR"
] @keyword

(comment) @comment.line

(image_name) @type

(image_alias) @label

[
  (image_digest)
  (image_tag)
] @string.special

(image_tag
  ":" @punctuation.delimiter)

(image_digest
  "@" @punctuation.delimiter)

[
  (double_quoted_string)
  (heredoc_line)
  (json_string)
  (single_quoted_string)
  (unquoted_string)
] @string

(escape_sequence) @constant.character.escape

(path) @string.special.path

[
  (heredoc_end)
  (heredoc_marker)
] @label

[
  (mount_param)
  (param)
] @variable.parameter

(arg_instruction
  name: (unquoted_string) @variable)

(env_pair
  name: (unquoted_string) @variable)

(label_pair
  key: (_) @variable.other.member)

(user_instruction
  user: (_) @string.special)

(user_instruction
  group: (_) @string.special)

(variable) @variable

(expose_port) @constant.numeric.integer

(expose_port
  [
    "/tcp"
    "/udp"
  ] @type)

(line_continuation) @punctuation.special

(expansion
  [
    "$"
    "{"
    "}"
  ] @punctuation.special) @none

"=" @operator

(param
  "=" @variable.parameter)

(mount_param_param
  "=" @variable.parameter)

[
  ","
  ":"
] @punctuation.delimiter

[
  "["
  "]"
] @punctuation.bracket
