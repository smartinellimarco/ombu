((comment) @injection.content
  (#set! injection.language "comment"))

; The scripts of a file, but for the macros in them: these are of the spec
((script_line
  [
    (script_content) @injection.content
    (_)
  ]*) @injection.content
  (#not-has-ancestor? @injection.content "file_trigger" "runtime_scriptlet_interpreter" "trigger")
  (#set! injection.language "bash")
  (#set! injection.combined))

((runtime_scriptlet_interpreter
  interpreter: (script_interpreter
    program: (interpreter_program) @_program)
  (script_block) @injection.content)
  (#eq? @_program "<lua>")
  (#set! injection.language "lua")
  (#set! injection.include-children))

((runtime_scriptlet_interpreter
  interpreter: (script_interpreter
    program: (interpreter_program) @_program)
  (script_block) @injection.content)
  (#match? @_program "/(ba)?sh$")
  (#set! injection.language "bash")
  (#set! injection.include-children))

((runtime_scriptlet_interpreter
  interpreter: (script_interpreter
    program: (interpreter_program) @_program)
  (script_block) @injection.content)
  (#match? @_program "python")
  (#set! injection.language "python")
  (#set! injection.include-children))

((runtime_scriptlet_interpreter
  interpreter: (script_interpreter
    program: (interpreter_program) @_program)
  (script_block) @injection.content)
  (#match? @_program "perl")
  (#set! injection.language "perl")
  (#set! injection.include-children))

([
  (file_trigger
    (script_block) @injection.content)
  (trigger
    (script_block) @injection.content)
]
  (#set! injection.language "bash")
  (#set! injection.include-children))

([
  (file_trigger
    interpreter: (script_interpreter
      program: (interpreter_program) @_program)
    (script_block) @injection.content)
  (trigger
    interpreter: (script_interpreter
      program: (interpreter_program) @_program)
    (script_block) @injection.content)
]
  (#eq? @_program "<lua>")
  (#set! injection.language "lua")
  (#set! injection.include-children))

((shell_command
  (script_code) @injection.content)
  (#set! injection.combined "parent")
  (#set! injection.language "bash"))

((macro_expansion
  (builtin) @_builtin
  (script_code) @injection.content)
  (#eq? @_builtin "lua:")
  (#set! injection.language "lua"))
