import "@stdlib/deploy";
^^^^^^ @keyword.control.import
       ^^^^^^^^^^^^^^^^ @string.special.path
/** d */
^^^^^^^^ @comment.block.documentation
@interface("x")
^^^^^^^^^^ @attribute
trait T with A { const X: Int = 1; virtual fun f(); }
^^^^^ @keyword.storage.type
      ^ @type
        ^^^^ @keyword
             ^ @type
                 ^^^^^ @keyword.storage.type
                       ^ @constant
                                   ^^^^^^^ @keyword.storage.modifier
                                           ^^^ @keyword.function
                                               ^ @function.method
message(0x1) M { a: Int as uint32; b: Address?; }
^^^^^^^ @keyword.storage.type
             ^ @type
                 ^ @variable.other.member
                    ^^^ @type.builtin
                        ^^ @keyword.operator
                           ^^^^^^ @type.builtin
                                             ^ @operator
struct S { m: map<Int, Cell>; }
              ^^^ @type.builtin
                 ^ @punctuation.bracket
                       ^^^^ @type.builtin
@name(foo) native foo(a: Int): Int;
^^^^^ @attribute
      ^^^ @function
           ^^^^^^ @keyword.function
                  ^^^ @function
                      ^ @variable.parameter
asm(a -> 1) extends fun g(self: Int): Int { 1 PUSHINT b{0101} <{ NOP }>c PUSHCONT }
^^^ @keyword.function
    ^ @variable.parameter
            ^^^^^^^ @keyword.storage.modifier
                                            ^ @constant.numeric.integer
                                              ^^^^^^^ @function.builtin
                                                      ^^^^^^^ @constant.numeric.integer
                                                              ^^ @punctuation.bracket
                                                                     ^^^ @punctuation.bracket
contract K(owner: Address) with T {
^^^^^^^^ @keyword.storage.type
         ^ @type
                                ^ @type
  x: Int = 0;
  ^ @variable.other.member
           ^ @constant.numeric.integer
  init(o: Address) { self.x = 1; }
  ^^^^ @keyword.function
                     ^^^^ @variable.builtin
                          ^ @variable.other.member
  receive(msg: M) {
  ^^^^^^^ @keyword.function
    let c: Context = context();
    ^^^ @keyword.storage.type
        ^ @variable
           ^^^^^^^ @type.builtin
                     ^^^^^^^ @function
    require(sender() == self.owner, "x\n");
    ^^^^^^^ @function.builtin
            ^^^^^^ @function.builtin
                     ^^ @operator
                                      ^^ @constant.character.escape
    if (a && b) { return; } else { }
    ^^ @keyword.control.conditional
          ^^ @operator
                  ^^^^^^ @keyword.control.return
                            ^^^^ @keyword.control.conditional
    foreach (k, v in self.m) { }
    ^^^^^^^ @keyword.control.repeat
                  ^^ @keyword.control.repeat
    try { throw(1); } catch (e) { }
    ^^^ @keyword.control.exception
                      ^^^^^ @keyword.control.exception
    let s = S{ m: null };
            ^ @constructor
               ^ @variable.other.member
                  ^^^^ @constant.builtin
    a = b ? true : false; a!!; a.foo(1);
          ^ @operator
            ^^^^ @constant.builtin.boolean
                 ^ @operator
                           ^^ @operator
                                 ^^^ @function.method
    initOf K(1);
    ^^^^^^ @keyword.operator
           ^ @type
    g(SendIgnoreErrors, msg);
      ^^^^^^^^^^^^^^^^ @constant.builtin
  }
  get fun y(): Int { return ~1; }
  ^^^ @keyword.storage.modifier
          ^ @function.method
}
// note
^^^^^^^ @comment.line
