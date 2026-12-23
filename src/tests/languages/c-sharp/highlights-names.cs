using A.B;
^^^^^ @keyword.control.import
      ^ @namespace
       ^ @punctuation.delimiter
        ^ @namespace
using X = A.D;
          ^ @namespace
            ^ @type
namespace N;
^^^^^^^^^ @keyword.storage.type
          ^ @namespace
/// <summary>
^^^^^^^^^^^^^ @comment.line.documentation
[Attr(F = 1)]
 ^^^^ @attribute
      ^ @variable.other.member
          ^ @constant.numeric.integer
public abstract class Foo<T> : Bar, IBaz<int> where T : new()
^^^^^^ @keyword.storage.modifier
       ^^^^^^^^ @keyword.storage.modifier
                ^^^^^ @keyword.storage.type
                      ^^^ @type
                          ^ @type.parameter
                               ^^^ @type
                                    ^^^^ @type
                                         ^^^ @type.builtin
                                              ^^^^^ @keyword
                                                    ^ @type.parameter
                                                        ^^^ @keyword.operator
{
    private List<string> a = new List<string>();
            ^^^^ @type
                 ^^^^^^ @type.builtin
                         ^ @variable.other.member
                             ^^^ @keyword.operator
                                 ^^^^ @constructor
    public Foo(int b) : base(b) { }
           ^^^ @constructor
               ^^^ @type.builtin
                   ^ @variable.parameter
                        ^^^^ @variable.builtin
                             ^ @variable.parameter
    int C { get; set { a = value; } }
    ^^^ @type.builtin
        ^ @variable.other.member
            ^^^ @keyword
                 ^^^ @keyword
                           ^^^^^ @variable.builtin
    async Task Run(out Foo d, string e = null)
    ^^^^^ @keyword.storage.modifier
          ^^^^ @type
               ^^^ @function.method
                   ^^^ @keyword.storage.modifier
                           ^ @variable.parameter
                                         ^^^^ @constant.builtin
    {
        var x = await d.E.Go(e, g: 1.5);
        ^^^ @type.builtin
            ^ @variable
              ^ @operator
                ^^^^^ @keyword.control
                      ^ @variable.parameter
                        ^ @variable.other.member
                          ^^ @function.method
                             ^ @variable.parameter
                                ^ @variable.parameter
                                   ^^^ @constant.numeric.float
                                       ^ @punctuation.delimiter
        if (x is Foo { F: not null } y) return;
        ^^ @keyword.control.conditional
              ^^ @keyword.operator
                 ^^^ @type
                     ^ @punctuation.bracket
                       ^ @variable.other.member
                          ^^^ @keyword.operator
                              ^^^^ @constant.builtin
                                        ^^^^^^ @keyword.control.return
        foreach (var z in this.a) { break; }
        ^^^^^^^ @keyword.control.repeat
                       ^^ @keyword.control.repeat
                          ^^^^ @variable.builtin
                               ^ @variable.other.member
                                    ^^^^^ @keyword.control.repeat
        switch (x) { case 'c': throw new Exception($"a{x:F}"); default: break; }
        ^^^^^^ @keyword.control.conditional
                     ^^^^ @keyword.control.conditional
                          ^^^ @constant.character
                               ^^^^^ @keyword.control.exception
                                         ^^^^^^^^^ @constructor
                                                      ^ @punctuation.special
                                                       ^ @variable
                                                               ^^^^^^^ @keyword.control.conditional
        Call(a?.h, typeof(Foo), nameof(x), x ?? true);
        ^^^^ @function
             ^ @variable.other.member
                ^ @variable.other.member
                   ^^^^^^ @keyword.operator
                          ^^^ @type
                                ^^^^^^ @keyword.operator
                                             ^^ @operator
                                                ^^^^ @constant.builtin.boolean
    }
}
enum Color { Red = 1 }
^^^^ @keyword.storage.type
     ^^^^^ @type
             ^^^ @type.enum.variant
#region a
        ^ @string
#endregion
// note
^^^^^^^ @comment.line
