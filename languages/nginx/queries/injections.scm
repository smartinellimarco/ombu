; From Helix (MPL-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((lua_block
  (lua_code)+ @injection.content)
  (#set! injection.language "lua")
  (#set! injection.include-children))
