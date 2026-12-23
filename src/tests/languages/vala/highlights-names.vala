// note
^^^^^^^ @comment.line
/** doc */
^^^^^^^^^^ @comment.block.documentation
using Gtk;
^^^^^ @keyword.control.import
      ^^^ @namespace
namespace Foo.Bar {
^^^^^^^^^ @keyword.storage.type
          ^^^ @namespace
  [CCode (cname = "x")]
  ^ @punctuation.bracket
   ^^^^^ @attribute
          ^^^^^ @variable.parameter
                  ^^^ @string
  public class Baz<T> : Object {
  ^^^^^^ @keyword.storage.modifier
         ^^^^^ @keyword.storage.type
               ^^^ @type
                   ^ @type
                        ^^^^^^ @type
    public const int MAX = 10;
           ^^^^^ @keyword.storage.type
                 ^^^ @type.builtin
                     ^^^ @constant
                           ^^ @constant.numeric.integer
    private string? name = null;
            ^^^^^^ @type.builtin
                  ^ @operator
                    ^^^^ @variable.other.member
                           ^^^^ @constant.builtin
    public int age { get; set; default = 1; }
               ^^^ @variable.other.member
                     ^^^ @keyword
                          ^^^ @keyword
                               ^^^^^^^ @keyword
    public signal void changed (int a);
           ^^^^^^ @keyword.storage.type
                  ^^^^ @type.builtin
                       ^^^^^^^ @variable.other.member
                                    ^ @variable.parameter
    construct { }
    ^^^^^^^^^ @keyword
    public Baz.with_name (string n, owned T? t) throws IOError {
           ^^^ @type
               ^^^^^^^^^ @constructor
                                    ^^^^^ @keyword.storage.modifier
                                                ^^^^^^ @keyword.control.exception
                                                       ^^^^^^^ @type
      this.name = @"a $n";
      ^^^^ @variable.builtin
           ^^^^ @variable.other.member
                  ^^^^ @string
                      ^ @punctuation.special
                       ^ @variable.parameter
      base ();
      ^^^^ @variable.builtin
    }
    public static async int run (out int x) requires (x > 0) {
                            ^^^ @function
                                 ^^^ @keyword.storage.modifier
                                            ^^^^^^^^ @keyword
                                                      ^ @variable.parameter
      var y = new Baz.with_name ("a\n%d".printf (1), null);
      ^^^ @keyword.storage.type
          ^ @variable
              ^^^ @keyword.operator
                  ^^^ @type
                      ^^^^^^^^^ @constructor
                                   ^^ @constant.character.escape
                                     ^^ @constant.character.escape
                                         ^^^^^^ @function.method
      foreach (var i in list) { if (i is int && !b) continue; else break; }
      ^^^^^^^ @keyword.control.repeat
                   ^ @variable
                     ^^ @keyword.control.repeat
                                ^^ @keyword.control.conditional
                                    ^ @variable
                                      ^^ @keyword.operator
                                             ^^ @operator
                                                    ^^^^^^^^ @keyword.control.repeat
                                                              ^^^^ @keyword.control.conditional
                                                                   ^^^^^ @keyword.control.repeat
      switch (a) { case 1: return 1; default: break; }
      ^^^^^^ @keyword.control.conditional
                   ^^^^ @keyword.control.conditional
                           ^^^^^^ @keyword.control.return
                                     ^^^^^^^ @keyword.control.conditional
      try { throw new IOError.FAILED ("x"); } catch (IOError e) { }
      ^^^ @keyword.control.exception
            ^^^^^ @keyword.control.exception
                      ^^^^^^^ @type
                              ^^^^^^ @constant
                                              ^^^^^ @keyword.control.exception
      changed.connect ((a, b) => { foo (a); });
                        ^ @variable.parameter
                              ^^ @operator
                                   ^^^ @function
                                        ^ @variable.parameter
      return x ?? 2.5f;
               ^^ @operator
                  ^^^^ @constant.numeric.float
    }
  }
  enum E { A, B = 2; }
  ^^^^ @keyword.storage.type
       ^ @type
           ^ @type.enum.variant
}
#if FOO
 ^^ @keyword.directive
#endif
 ^^^^^ @keyword.directive
