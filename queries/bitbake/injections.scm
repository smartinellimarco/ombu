; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
 (#set! injection.language "comment"))

((call
  function: (attribute
    object: (python_identifier) @_module
    attribute: (python_identifier) @_name)
  arguments: (argument_list
    "("
    .
    (comment)*
    .
    [
      (python_string
        (string_content) @injection.content)
      (concatenated_string
        (python_string
          (string_content) @injection.content))
    ]))
  (#any-of? @_module "re" "regex")
  (#any-of? @_name
    "compile" "findall" "finditer" "fullmatch" "match" "search" "split" "sub" "subn")
  (#set! injection.language "regex"))

; What a task runs
((function_definition
  (shell_content)+ @injection.content)
  (#set! injection.language "bash"))
