let t1 = @type(str?);
^^^ @keyword.storage.type
    ^^ @variable
       ^ @operator
         ^ @function.builtin
          ^^^^ @function.builtin
               ^^^ @type.builtin
                  ^ @operator
let t2 = @type(Array<num>);
    ^^ @variable
               ^^^^^ @type.builtin
                    ^ @punctuation.bracket
                     ^^^ @type.builtin
                        ^ @punctuation.bracket
let t3 = @type(inflight (num): bool);
    ^^ @variable
               ^^^^^^^^ @keyword.storage.modifier
                               ^^^^ @type.builtin
let t4 = @type(Shop);
    ^^ @variable
               ^^^^ @type
let where = @dirname;
    ^^^^^ @variable
            ^^^^^^^^ @constant.builtin
