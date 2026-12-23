/*!rules:re2c:words
^ @class.around +9
^ @definition.module +9
^ @fold +9
              ^^^^^ @name
    word = [a-z]+;
    ^^^^ @name
    ^^^^^^^^^^^^^^ @definition.constant

    // One of them
    ^^^^^^^^^^^^^^ @comment.around
    ^^^^^^^^^^^^^^ @comment.inside
    // and more
    ^^^^^^^^^^^ @comment.around
    ^^^^^^^^^^^ @comment.inside
    word {
    ^ @function.around +2
         ^ @fold +2
        return 1;
        ^^^^^^^^^ @function.inside
    }
    * { return 0; }
    ^^^^^^^^^^^^^^^ @function.around
        ^^^^^^^^^ @function.inside
*/
