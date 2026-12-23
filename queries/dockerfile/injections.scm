; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

; Each instruction is a command of its own, with its continued lines
((shell_command) @injection.content
  (#set! injection.language "bash")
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
