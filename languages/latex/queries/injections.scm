; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (block_comment)
  (comment_environment
    comment: (comment))
  (line_comment)
] @injection.content
  (#set! injection.language "comment"))

((minted_environment
  (begin
    language: (curly_group_text
      (_) @injection.language))
  code: (source_code) @injection.content))

((generic_command
  command: (command_name) @_name
  arg: (curly_group
    (_) @injection.language)
  arg: (curly_group) @injection.content)
  (#eq? @_name "\\mintinline")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.include-children))

([
  (pycode_environment
    code: (source_code) @injection.content)
  (sageblock_environment
    code: (source_code) @injection.content)
  (sagesilent_environment
    code: (source_code) @injection.content)
]
  (#set! injection.language "python"))

((luacode_environment
  code: (source_code) @injection.content)
  (#set! injection.language "lua"))

([
  (asy_environment
    code: (source_code) @injection.content)
  (asydef_environment
    code: (source_code) @injection.content)
]
  (#set! injection.language "c"))

; \begin{lstlisting}[language=Python]
((listing_environment
  begin: (begin
    options: (brack_group_key_value
      (key_value_pair
        key: (text) @_key
        value: (value
          (text) @injection.language))))
  code: (source_code) @injection.content)
  (#eq? @_key "language"))

((inline_verbatim
  (brack_group_key_value
    (key_value_pair
      key: (text) @_key
      value: (value
        (text) @injection.language)))
  code: (source_code) @injection.content)
  (#eq? @_key "language")
  (#offset! @injection.content 0 1 0 -1))
