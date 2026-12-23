//! The *file*
^^^^^^^^ @comment.line.documentation
         ^^^^ @markup.italic

/// Turns *a* lamp on.
^^^^^^^^^^ @comment.line.documentation
           ^ @markup.italic
              ^^^^^^^^ @comment.line.documentation
///
^^^ @comment.line.documentation
/// - `one`
^^^ @comment.line.documentation
    ^^ @markup.list.unnumbered
       ^^^ @markup.raw.inline
fn a() {}
^^ @keyword.function
   ^ @function

/// ```
^^^ @comment.line.documentation
fn b() {}
^^ @keyword.function
   ^ @function

/// The *next*
^^^^^^^^ @comment.line.documentation
         ^^^^ @markup.italic
fn c() {}
^^ @keyword.function
   ^ @function
