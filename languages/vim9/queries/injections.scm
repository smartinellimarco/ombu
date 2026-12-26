; inherits: _vim

((legacy_function) @injection.content
  (#set! injection.language "vim"))

((command
  name: (command_name) @_name
  arguments: (arguments) @injection.content)
  (#any-of? @_name "leg" "lega" "legac" "legacy")
  (#set! injection.language "vim"))
