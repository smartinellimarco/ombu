# TODO
^ @awk
  ^^^^ @comment
/^a+$/ { "ls -l" | getline }
^ @awk
 ^^^^ @regex
     ^^^^^ @awk
          ^^^^^ @bash
               ^^^^^^^^^^^^^ @awk
$1 ~ "a+" { system("ls -l") }
^^^^^^ @awk
      ^^ @regex
        ^^^^^^^^^^^^ @awk
                    ^^^^^ @bash
                         ^^^^ @awk
{ printf "%5.2f", $1; a = sprintf("%d", 2) }
^^^^^^^^^^ @awk
          ^^^^^ @printf
               ^^^^^^^^^^^^^^^^^^^^ @awk
                                   ^^ @printf
                                     ^^^^^^^ @awk
