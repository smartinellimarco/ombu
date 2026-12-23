; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(options
  (_) @variable.parameter)

(options
  (_
    value: (string) @string))

(target
  name: (identifier) @function)

; What a file takes of others
(target_ref
  name: (identifier) @function)

(function_ref
  name: (identifier) @function)

(earthfile_ref) @string.special.path

(import_command
  alias: (identifier) @namespace)

; Variables
(variable) @variable

(build_arg
  name: (variable) @variable.parameter)

(label
  label: (identifier) @variable.other.member)

(docker_build_arg
  key: (identifier) @variable.parameter)

; Images
(image_name) @type

[
  (image_digest)
  (image_tag)
] @string.special

(user_command
  [
    user: (identifier) @string.special
    group: (identifier) @string.special
  ])

; Literals
[
  (double_quoted_string)
  (single_quoted_string)
  (unquoted_string)
] @string

(escape_sequence) @constant.character.escape

[
  (number)
  (version_major_minor)
] @constant.numeric.float

(expansion
  [
    "$"
    "("
    ")"
    "{"
    "}"
  ] @punctuation.special)

; Commands
[
  "ADD"
  "ARG"
  "BUILD"
  "CACHE"
  "CMD"
  "COPY"
  "DO"
  "ENTRYPOINT"
  "ENV"
  "EXPOSE"
  "FROM"
  "HEALTHCHECK"
  "HOST"
  "LABEL"
  "LET"
  "NONE"
  "ONBUILD"
  "PIPELINE"
  "PROJECT"
  "RUN"
  "SET"
  "SHELL"
  "STOPSIGNAL"
  "TRIGGER"
  "USER"
  "VERSION"
  "VOLUME"
  "WORKDIR"
  (function_command)
  (locally_command)
] @keyword

[
  "CATCH"
  "FINALLY"
  "TRY"
] @keyword.control.exception

[
  "ELSE"
  "ELSE IF"
  "IF"
] @keyword.control.conditional

[
  "FOR"
  "IN"
] @keyword.control.repeat

[
  "WAIT"
  "WITH DOCKER"
] @keyword.control

[
  "AS"
  "IMPORT"
] @keyword.control.import

[
  "AS LOCAL"
  "FROM DOCKERFILE"
  "GIT CLONE"
  "SAVE ARTIFACT"
  "SAVE IMAGE"
] @keyword

; An end is of what it ends
(for_command
  "END" @keyword.control.repeat)

(if_command
  "END" @keyword.control.conditional)

(try_command
  "END" @keyword.control.exception)

[
  (wait_command
    "END" @keyword.control)
  (with_docker_command
    "END" @keyword.control)
]

; Signs
[
  "="
  "+"
] @operator

[
  ","
  ":"
] @punctuation.delimiter

[
  "["
  "]"
] @punctuation.bracket

(line_continuation) @constant.character.escape

[
  (comment)
  (line_continuation_comment)
] @comment.line
