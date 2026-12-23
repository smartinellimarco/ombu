# TODO
  ^^^^ @comment
/^a+$/ { "ls -l" | getline }
  ^ @regex
          ^^ @bash
$1 ~ "a+" { system("ls -l") }
      ^ @regex
                    ^^ @bash
