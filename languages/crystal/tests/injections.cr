# TODO
  ^^^^ @comment
a = /^b+/
     ^^ @regex
c = <<-SQL
  select 1
  ^^^^^^ @sql
SQL
