; inherits: starlark
; From Helix (MPL-2.0).

; https://docs.tilt.dev/api.html
((call
  function: (identifier) @_function
  arguments: (argument_list
    .
    (string
      (string_content) @injection.content)))
  (#any-of? @_function "local" "run")
  (#set! injection.language "bash")
  (#set! injection.combined "parent"))

((call
  function: (identifier) @_function
  arguments: (argument_list
    .
    (string)
    .
    (string
      (string_content) @injection.content)))
  (#any-of? @_function "custom_build" "local_resource")
  (#set! injection.language "bash")
  (#set! injection.combined "parent"))

((keyword_argument
  name: (identifier) @_name
  value: (string
    (string_content) @injection.content))
  (#any-of? @_name "apply_cmd" "cmd" "command" "delete_cmd" "entrypoint" "serve_cmd")
  (#set! injection.language "bash")
  (#set! injection.combined "parent"))

((keyword_argument
  name: (identifier) @_name
  value: (string
    (string_content) @injection.content))
  (#any-of? @_name "apply_cmd_bat" "cmd_bat" "command_bat" "delete_cmd_bat" "serve_cmd_bat")
  (#set! injection.language "batch")
  (#set! injection.combined "parent"))

((keyword_argument
  name: (identifier) @_name
  value: (string
    (string_content) @injection.content))
  (#eq? @_name "dockerfile_contents")
  (#set! injection.language "dockerfile")
  (#set! injection.combined "parent"))
