; inherits: ini
((setting
  (setting_name) @_name
  (setting_value) @injection.content)
  (#match? @_name "^Exec")
  (#set! injection.language "bash"))
