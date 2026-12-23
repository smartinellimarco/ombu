# c
^^^ @comment.line
using extension auth;
      ^^^^^^^^^ @keyword.storage.type
                ^^^^ @namespace
module default {
^^^^^^ @keyword.storage.type
       ^^^^^^^ @namespace
  scalar type E extending enum<A, B>;
  ^^^^^^ @keyword.storage.type
         ^^^^ @keyword.storage.type
              ^ @type
                ^^^^^^^^^ @keyword
                          ^^^^ @keyword.storage.type
                               ^ @type.enum.variant
  scalar type S extending str { constraint max_len_value(10); }
                          ^^^ @type.builtin
                                ^^^^^^^^^^ @keyword.storage.type
                                           ^^^^^^^^^^^^^ @function
                                                         ^^ @none
  abstract type N {
  ^^^^^^^^ @keyword.storage.modifier
                ^ @type
    required name: str { constraint exclusive; }
    ^^^^^^^^ @keyword.storage.modifier
             ^^^^ @variable.other.member
                 ^ @punctuation.delimiter
  }
  type P extending N {
                   ^ @type
    multi y: P;
    ^^^^^ @keyword.storage.modifier
             ^ @type
    full := .name;
    ^^^^ @variable.other.member
         ^^ @operator
             ^^^^ @variable.other.member
    index on (.x);
    ^^^^^ @keyword.storage.type
          ^^ @keyword
    access policy own allow all using (true);
    ^^^^^^ @keyword.storage.modifier
           ^^^^^^ @keyword.storage.type
                  ^^^ @function
                      ^^^^^ @keyword
                                       ^^^^ @constant.builtin.boolean
    trigger t after insert for each do (1);
    ^^^^^^^ @keyword.storage.type
            ^ @function
              ^^^^^ @keyword
                                        ^ @none
    annotation title := 'q';
    ^^^^^^^^^^ @keyword.storage.type
               ^^^^^ @attribute
                        ^^^ @string
  }
  function f(a: str) -> str using (a);
  ^^^^^^^^ @keyword.function
           ^ @function
             ^ @variable.parameter
                     ^^ @operator
                            ^^^^^ @keyword
  alias Q := (a);
  ^^^^^ @keyword.storage.type
        ^ @type
  global current: uuid;
  ^^^^^^ @keyword.storage.type
         ^^^^^^^ @variable
                  ^^^^ @type.builtin
}
