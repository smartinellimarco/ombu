; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((regex
  (_) @injection.content)
  (#set! injection.language "regex"))

(external_command
  (content) @injection.content
  (#set! injection.language "bash"))

; The lines of a recipe go to the shell. With a shebang, all of them to what it says.
(recipe_body
  !shebang
  (recipe_line) @injection.content
  (#set! injection.language "bash")
  (#set! injection.combined "parent"))

(recipe_body
  (shebang_line
    (shebang_shell) @injection.language)
  (recipe_line) @injection.content
  (#set! injection.combined "parent"))

((recipe_body
  (shebang_line
    (shebang_shell) @_shell)
  (recipe_line) @injection.content)
  (#match? @_shell "python")
  (#set! injection.language "python")
  (#set! injection.combined "parent"))

((recipe_body
  (shebang_line
    (shebang_shell) @_shell)
  (recipe_line) @injection.content)
  (#any-of? @_shell "bun" "deno" "node" "nodejs")
  (#set! injection.language "javascript")
  (#set! injection.combined "parent"))

; A file that says to use the shell of Windows
((file
  (setting
    name: "shell"
    .
    ":="
    .
    "["
    .
    (string) @_shell)
  (recipe
    (recipe_body
      !shebang
      (recipe_line) @injection.content)))
  (#match? @_shell "powershell|pwsh")
  (#set! injection.language "powershell")
  (#set! injection.combined "parent"))

; What is put in reads as a word
(interpolation) @injection.word
