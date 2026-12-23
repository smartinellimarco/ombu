// c
^^^^ @comment.line
/* d */
^^^^^^^ @comment.block
type tA = (x: int, y: seq[bool]);
^^^^ @keyword.storage.type
     ^^ @type
        ^ @operator
           ^ @variable.other.member
            ^ @punctuation.delimiter
              ^^^ @type.builtin
                 ^ @punctuation.delimiter
                      ^^^ @type.builtin
                                ^ @punctuation.delimiter
enum E { A, B }
^^^^ @keyword.storage.type
     ^ @type.enum
         ^ @type.enum.variant
event eReq : tA;
^^^^^ @keyword.storage.type
      ^^^^ @constant
             ^^ @type
machine Client {
^^^^^^^ @keyword.storage.type
        ^^^^^^ @type
  var m: machine;
  ^^^ @keyword.storage.type
      ^ @variable
         ^^^^^^^ @type.builtin
  start state Init {
  ^^^^^ @keyword.storage.modifier
        ^^^^^ @keyword.storage.type
              ^^^^ @label
    entry (p: machine) {
    ^^^^^ @keyword
           ^ @variable.parameter
      m = p;
          ^ @variable.parameter
      send m, eReq, (x = 1, y = default(seq[bool]));
      ^^^^ @keyword
              ^^^^ @constant
                     ^ @variable.other.member
                                ^^^^^^^ @function.builtin
      goto Wait;
      ^^^^ @keyword
           ^^^^ @label
    }
    on eNo do { x = 1; }
    ^^ @keyword
       ^^^ @constant
           ^^ @keyword
                    ^ @constant.numeric.integer
    on eResp do foo;
                ^^^ @function
    defer eNo;
    ^^^^^ @keyword
  }
  hot state Wait { }
  ^^^ @keyword.storage.modifier
  fun foo(a: int): bool {
  ^^^ @keyword.function
      ^^^ @function
          ^ @variable.parameter
    if (a > 1 && i in s) { return true; } else { raise halt; }
    ^^ @keyword.control.conditional
        ^ @variable.parameter
          ^ @operator
              ^^ @operator
                   ^^ @keyword.operator
                           ^^^^^^ @keyword.control.return
                                  ^^^^ @constant.builtin.boolean
                                          ^^^^ @keyword.control.conditional
                                                 ^^^^^ @keyword
                                                       ^^^^ @constant.builtin
    while (i < sizeof(s)) { break; }
    ^^^^^ @keyword.control.repeat
               ^^^^^^ @function.builtin
                            ^^^^^ @keyword.control.repeat
    foreach (x in s) { print format("a", x); }
    ^^^^^^^ @keyword.control.repeat
               ^^ @keyword.control.repeat
                       ^^^^^ @function.builtin
                             ^^^^^^ @function.builtin
                                    ^^^ @string
    x = new Client(this);
        ^^^ @keyword.operator
            ^^^^^^ @type
                   ^^^^ @variable.builtin
    y = null as tA;
        ^^^^ @constant.builtin
             ^^ @keyword.operator
                ^^ @type
  }
}
spec Safe observes eReq { cold state X { } }
^^^^ @keyword.storage.type
     ^^^^ @type
          ^^^^^^^^ @keyword
                   ^^^^ @constant
                          ^^^^ @keyword.storage.modifier
test tc [main=Client]: assert Safe in { Client };
^^^^ @keyword.storage.type
     ^^ @function
         ^^^^ @keyword
              ^^^^^^ @type
                       ^^^^^^ @keyword
                                        ^^^^^^ @type
module M = { Client };
^^^^^^ @keyword.storage.type
       ^ @namespace
