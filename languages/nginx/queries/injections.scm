((comment) @injection.content
  (#set! injection.language "comment"))

((lua_code) @injection.content
  (#set! injection.language "lua"))

((pattern) @injection.content
  (#set! injection.language "regex"))

; content_by_lua 'ngx.say("a")';
((directive
  name: (name) @_name
  (string) @injection.content .)
  (#match? @_name "_by_lua$")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "lua"))

; perl 'sub { … }';
((directive
  name: (name) @_name
  (string) @injection.content .)
  (#any-of? @_name "perl" "perl_set")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "perl"))

; What a template puts in on a line of its own is no name here
((conf)
  (#set! injection.alone "break"))
