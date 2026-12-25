fn main() {
^^^^^^^^^^^ @rust
    format!("a {x}");
    ^^^^^^^^^ @rust
             ^^^^^ @rust_format_args
                  ^^^ @rust
    assert_eq!(a, "b {", "c {x}");
    ^^^^^^^^^^^^^^^^^^^^^^ @rust
                          ^^^^^ @rust_format_args
                               ^^^ @rust
    write!(f, "d {}", "e");
    ^^^^^^^^^^^ @rust
               ^^^^ @rust_format_args
                   ^^^^ @rust
                       ^ @rust_format_args
                        ^^^ @rust
    info!(target: "f {", g = 1, "h {x}");
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @rust
                                 ^^^^^ @rust_format_args
                                      ^^^ @rust
}
^ @rust
