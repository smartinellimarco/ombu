// re2rust $INPUT -o $OUTPUT
^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @re2c
fn lex(s: &[u8]) -> i32 {
^^^^^^^^^^^^^^^^^^^^^^^^^ @rust
    /*!re2c
    ^^^^^^^ @re2c
        re2c:YYPEEK = "a"
        ^^^^^^^^^^^^^^^^^ @re2c
                      "b";
                      ^^^^ @re2c
        "x" { return 1; }
        ^^^^^^ @re2c
              ^^^^^^^^^ @rust
                        ^ @re2c
    */
    ^^ @re2c
}
^ @rust
