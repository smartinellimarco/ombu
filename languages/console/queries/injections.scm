((shell
  (command) @injection.content)
  (#set! injection.combined "parent")
  (#set! injection.language "bash"))

((powershell
  (command) @injection.content)
  (#set! injection.combined "parent")
  (#set! injection.language "powershell"))

((batch
  (command) @injection.content)
  (#set! injection.combined "parent")
  (#set! injection.language "batch"))
