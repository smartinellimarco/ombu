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
fn a() void {}
^^ @keyword.function
   ^ @function
       ^^^^ @type.builtin

/// ```
^^^ @comment.line.documentation
fn b() void {}
^^ @keyword.function
   ^ @function
       ^^^^ @type.builtin

/// The *next*
^^^^^^^^ @comment.line.documentation
         ^^^^ @markup.italic
fn c() void {}
^^ @keyword.function
   ^ @function
       ^^^^ @type.builtin
