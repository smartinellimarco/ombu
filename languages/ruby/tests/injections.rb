a = <<~SQL
^^^^^^^^^^ @ruby
  select #{b} from c
  ^^^^^^^ @sql
         ^^^^ @ruby
              ^^^^^^ @sql
SQL
^^^ @ruby
/^a/
^ @ruby
 ^^ @regex
   ^ @ruby
`ls -l`
^ @ruby
 ^^^^^ @bash
      ^ @ruby
system("ls -l")
^^^^^^^^ @ruby
        ^^^^^ @bash
             ^^ @ruby
# TODO
^^^^^^ @comment
format("%d", 1)
^^^^^^^^ @ruby
        ^^ @printf
          ^^^^^ @ruby
"%s" % a
^ @ruby
 ^^ @printf
   ^^^^^ @ruby
