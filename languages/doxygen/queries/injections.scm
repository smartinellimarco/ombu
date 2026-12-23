; From nvim-treesitter (Apache-2.0).

((declaration) @injection.content
  (#set! injection.language "cpp"))

; \code ... \endcode, of C++ when it doesn't say
((code_block
  .
  (command_name)
  .
  (source)+ @injection.content)
  (#set! injection.language "cpp"))

(code_block
  (language) @injection.language
  .
  (source)+ @injection.content)

; \code{py}, and the \code{.py} of a file
((code_block
  (options) @injection.language
  .
  (source)+ @injection.content)
  (#match? @injection.language "^[{][^.]")
  (#offset! @injection.language 0 1 0 -1))

((code_block
  (options) @injection.language
  .
  (source)+ @injection.content)
  (#match? @injection.language "^[{][.]")
  (#offset! @injection.language 0 2 0 -1))

((diagram
  .
  (command_name) @_command
  (source)+ @injection.content)
  (#match? @_command "dot$")
  (#set! injection.language "dot"))

((diagram
  .
  (command_name) @_command
  (source)+ @injection.content)
  (#match? @_command "mermaid$")
  (#set! injection.language "mermaid"))

((verbatim
  .
  (command_name) @_command
  (source)+ @injection.content)
  (#match? @_command "htmlonly$")
  (#set! injection.language "html"))

((verbatim
  .
  (command_name) @_command
  (source)+ @injection.content)
  (#match? @_command "(docbook|xml)only$")
  (#set! injection.language "xml"))

((verbatim
  .
  (command_name) @_command
  (source)+ @injection.content)
  (#match? @_command "latexonly$")
  (#set! injection.language "latex"))

((formula
  (source)+ @injection.content)
  (#set! injection.language "latex"))
