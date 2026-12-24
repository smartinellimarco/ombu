object Query1: TQuery
^^^^^^^^^^^^^^^^^^^^^ @dfm
  SQL.Strings = (
  ^^^^^^^^^^^^^^^ @dfm
    'select a'
    ^ @dfm
     ^^^^^^^^ @sql
             ^ @dfm
    '  from b')
    ^ @dfm
       ^^^^^^ @sql
             ^^ @dfm
end
^^^ @dfm
