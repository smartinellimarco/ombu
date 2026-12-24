my $c = \&b; &$c(1); &foo;
^^ @keyword.storage.modifier
   ^^ @variable
      ^ @operator
        ^ @operator
         ^^ @function
             ^^^ @function
                 ^ @constant.numeric
                     ^^^^ @function
my @x = <*.c>;
^^ @keyword.storage.modifier
   ^^ @variable
      ^ @operator
        ^ @operator
         ^^^ @string
            ^ @operator
$r->@*; $r->$#*; $r->&*; $r->%*; $r->$*;
^^ @variable
    ^^ @operator
        ^^ @variable
            ^^^ @operator
                 ^^ @variable
                     ^^ @operator
                         ^^ @variable
                             ^^ @operator
                                 ^^ @variable
                                     ^^ @operator
format A =
^^^^^^ @keyword.storage.type
       ^ @function
         ^ @operator
@<<<
^^^^ @string
$a
^^ @string
.
^ @string
goto &Mojo::Base::import;
^^^^ @keyword.control
     ^^^^^^^^^^^^^^^^^^^ @function
while (not $n) { print STDERR 1.0.0; } continue { }
^^ @keyword.control.repeat
       ^^^ @keyword.operator
           ^^ @variable
                 ^^^^^ @function.builtin
                       ^^^^^^ @variable.builtin
                              ^^^^^ @constant.numeric
                                       ^^^^^^^^ @keyword.control.repeat
$n =~ m{^\s*(?<b>[^:]+)\s*$c{d}:$}x;
^^ @variable
   ^^ @operator
      ^^ @string.regexp
        ^ @operator
         ^^ @constant.character.escape
           ^ @operator
               ^ @label
                  ^ @operator
                   ^ @constant.character
                     ^ @operator
                       ^^ @constant.character.escape
                         ^ @operator
                          ^^ @variable
                             ^ @variable.other.member
                               ^ @string.regexp
                                ^ @operator
                                 ^ @string.regexp
                                  ^ @string.special
@l = split /\s*,\s*/, $n;
^^ @variable
   ^ @operator
     ^^^^^ @function.builtin
           ^ @string.regexp
            ^^ @constant.character.escape
              ^ @operator
               ^ @string.regexp
                ^^ @constant.character.escape
                  ^ @operator
                   ^ @string.regexp
                      ^^ @variable
