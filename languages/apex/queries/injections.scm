; From nvim-treesitter (Apache-2.0).

([
  (block_comment)
  (line_comment)
] @injection.content
  (#set! injection.language "comment"))

((block_comment) @injection.content
  (#match? @injection.content "^/\\*\\*[^*/]")
  (#set! injection.language "javadoc"))

; Database.query('SELECT Id FROM Account')
((method_invocation
  object: (identifier) @_class
  name: (identifier) @_method
  arguments: (argument_list
    .
    (string_literal) @injection.content))
  (#match? @_class "^(?i:Database)$")
  (#match? @_method "^(?i:countQuery|getQueryLocator|query)(?i:WithBinds)?$")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "soql"))

((method_invocation
  object: (identifier) @_class
  name: (identifier) @_method
  arguments: (argument_list
    .
    (string_literal) @injection.content))
  (#match? @_class "^(?i:Search)$")
  (#match? @_method "^(?i:query)$")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "sosl"))

((method_invocation
  object: (identifier) @_class
  name: (identifier) @_method
  arguments: (argument_list
    .
    (string_literal) @injection.content))
  (#match? @_class "^(?i:Pattern)$")
  (#match? @_method "^(?i:compile|matches)$")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))
