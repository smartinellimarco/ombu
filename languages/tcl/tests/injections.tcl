# TODO
  ^^^^ @comment
regexp -nocase {[a-z]+} $x m
                ^^^^^ @regex
                     ^ @regex
critcl::ccode { int a = '{' + '}'; }
                ^^^ @c
critcl::ccode {
    static void clear(int *a) { *a = 0; }
    ^^^^^^ @c
                                 ^^^^^ @c
}
regexp {^[a-z]{2}$} $x
         ^^^^^^^^ @regex
