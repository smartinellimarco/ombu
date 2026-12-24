; SQL.Strings = ('select 1')
((property
  name: (property_name) @_name
  value: [
    (string
      (string_content) @injection.content)
    (list
      (string
        (string_content) @injection.content))
  ])
  (#match? @_name "(?i)sql(\\.strings|text)?$|^CommandText$")
  (#set! injection.language "sql")
  (#set! injection.combined "parent"))
