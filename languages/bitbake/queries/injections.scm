((comment) @injection.content
  (#set! injection.language "comment"))

; What a task runs. A `${@d.getVar("A")}` is a `${@}` for the shell.
((shell) @injection.content
  (#set! injection.language "bash")
  (#set! injection.include-unnamed-children))

((python) @injection.content
  (#set! injection.language "python"))

((python_definition) @injection.content
  (#set! injection.language "python")
  (#set! injection.include-children))
