; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

; Each instruction is a command of its own, without the comments in the middle
((shell_command
  [
    (comment)
    (line_continuation) @injection.content @_cut
    (shell_fragment) @injection.content
  ]+)
  (#not-match? @_cut "^`")
  (#set! injection.language "bash")
  (#set! injection.include-children))

; # escape=` is for the paths of Windows, where the commands are of cmd
((source_file
  .
  (comment) @_escape
  (run_instruction
    (shell_command
      [
        (comment)
        (line_continuation)
        (shell_fragment) @injection.content
      ]+)))
  (#match? @_escape "^#\\s*[eE][sS][cC][aA][pP][eE]\\s*=\\s*`")
  (#set! injection.language "batch")
  (#set! injection.include-children))

((run_instruction
  (heredoc_block
    [
      (heredoc_line) @injection.content
      "\n" @injection.content
    ]+))
  (#set! injection.language "bash"))

; COPY <<EOF /a/b.sh: the name of the file says the language
(copy_instruction
  (path
    (heredoc_marker))
  .
  (path) @injection.language
  (heredoc_block
    [
      (heredoc_line) @injection.content
      "\n" @injection.content
    ]+))

; SHELL ["pwsh", "-Command"]: the commands from there on
((source_file
  (shell_instruction
    (json_string_array
      .
      (json_string) @_shell))
  (run_instruction
    (shell_command
      [
        (comment)
        (line_continuation)
        (shell_fragment) @injection.content
      ]+)))
  (#match? @_shell "(pwsh|powershell)([.]exe)?\"$")
  (#set! injection.language "powershell")
  (#set! injection.include-children))

; RUN powershell -Command `
((run_instruction
  (shell_command
    .
    (shell_fragment) @_first @injection.content
    [
      (comment)
      (line_continuation)
      (shell_fragment) @injection.content
    ]*))
  (#match? @_first "^(pwsh|powershell)([.]exe)?\\s")
  (#set! injection.language "powershell")
  (#set! injection.include-children))

; What a template puts in on a line of its own is no name here
((source_file)
  (#set! injection.alone "break"))
