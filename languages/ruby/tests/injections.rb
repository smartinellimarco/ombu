a = <<~SQL
  select #{b} from c
  ^^^^^^ @sql
SQL
/^a/
 ^ @regex
`ls -l`
 ^^ @bash
system("ls -l")
        ^^ @bash
# TODO
  ^^^^ @comment
