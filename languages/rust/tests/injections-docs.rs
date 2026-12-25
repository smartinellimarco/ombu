/// ```
^^^ @rust
    ^^^ @markdown
/// # use std::fmt;
^^^^^^^^^^^^^^^^^^^ @rust
/// let x = 1;
^^^^^^^^^^^^^^ @rust
#[doc = concat!("let y = ", stringify!($T), ";")]
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @rust
/// ```
^^^ @rust
    ^^^ @markdown
/// Some *text*
^^^ @rust
    ^^^^^^^^^^^ @markdown_inline
fn a() {}
^^^^^^^^^ @rust
