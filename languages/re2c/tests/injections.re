int next(char *at) {
^^^^^^^^^^^^^^^^^^^^ @cpp
    /*!re2c
    ^^^^^^^ @re2c
        // TODO: more of them
        ^^^^^^^^^^^^^^^^^^^^^ @comment
        "a" { return at[0]; /* one */ }
        ^^^^^^ @re2c
              ^^^^^^^^^^^^^ @cpp
                            ^^^^^^^^^ @comment
                                      ^ @re2c
        "b" := return 1;
        ^^^^^^ @re2c
               ^^^^^^^^^ @cpp
    */
    ^^ @cpp
}
^ @re2c
