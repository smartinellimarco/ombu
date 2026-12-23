; From Helix (MPL-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

; A shader is written in a language close to GLSL
((section
  (attribute
    (identifier) @_type
    (string) @_value)
  (property
    (path) @_path
    (string) @injection.content))
  (#eq? @_type "type")
  (#eq? @_value "\"Shader\"")
  (#eq? @_path "code")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "glsl"))

((section
  (attribute
    (identifier) @_type
    (string) @_value)
  (property
    (path) @_path
    (string) @injection.content))
  (#eq? @_type "type")
  (#eq? @_value "\"GDScript\"")
  (#eq? @_path "script/source")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "gdscript"))

; A shader in a file of its own
((section
  (identifier) @_section
  (property
    (path) @_path
    (string) @injection.content))
  (#eq? @_section "resource")
  (#eq? @_path "code")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "glsl"))
