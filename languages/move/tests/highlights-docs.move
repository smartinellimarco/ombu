module a::b {
^^^^^^ @keyword.storage.type
       ^ @namespace
          ^ @namespace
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
    fun a() {}
    ^^^ @keyword.function
        ^ @function

    /// ```
    ^^^ @comment.line.documentation
    fun b() {}
    ^^^ @keyword.function
        ^ @function

    /// The *next*
    ^^^^^^^^ @comment.line.documentation
             ^^^^ @markup.italic
    fun c() {}
    ^^^ @keyword.function
        ^ @function
}
