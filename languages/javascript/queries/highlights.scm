; inherits: ecma,_javascript,_jsx

; Glimmer's grammar of JavaScript doesn't read these yet

"using" @keyword.storage.type

(export_specifier
  "default" @keyword.control.import)

(field_definition
  "accessor" @keyword.storage.modifier)

[
  "defer"
  "source"
] @keyword.control.import
