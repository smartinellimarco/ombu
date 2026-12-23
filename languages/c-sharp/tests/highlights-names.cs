using A.B;
^^^^^ @keyword.control.import
      ^ @namespace
        ^ @namespace
using X = A.D;
^^^^^ @keyword.control.import
      ^ @type
        ^ @operator
          ^ @namespace
            ^ @type
namespace N;
^^^^^^^^^ @keyword.storage.type
          ^ @namespace
/// <summary>A <see cref="B"/></summary>
^^^^ @comment.line.documentation
     ^^^^^^^ @tag
             ^^ @comment.line.documentation
                ^^^ @tag
                    ^^^^ @attribute
                         ^^^ @string
                                ^^^^^^^ @tag
[Attr(F = 1)]
 ^^^^ @attribute
      ^ @variable.other.member
        ^ @operator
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
    ^^^^^^^ @keyword.storage.modifier
            ^^^^ @type
                 ^^^^^^ @type.builtin
                         ^ @variable.other.member
                           ^ @operator
                             ^^^ @keyword.operator
                                 ^^^^ @constructor
                                      ^^^^^^ @type.builtin
    public Foo(int b) : base(b) { }
    ^^^^^^ @keyword.storage.modifier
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
                       ^ @variable.other.member
                         ^ @operator
                           ^^^^^ @variable.builtin
    async Task Run(out Foo d, string e = null)
    ^^^^^ @keyword.storage.modifier
          ^^^^ @type
               ^^^ @function.method
                   ^^^ @keyword.storage.modifier
                       ^^^ @type
                           ^ @variable.parameter
                              ^^^^^^ @type.builtin
                                     ^ @variable.parameter
                                       ^ @operator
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
        if (x is Foo { F: not null } y) return;
        ^^ @keyword.control.conditional
            ^ @variable
              ^^ @keyword.operator
                 ^^^ @type
                       ^ @variable.other.member
                          ^^^ @keyword.operator
                              ^^^^ @constant.builtin
                                     ^ @variable
                                        ^^^^^^ @keyword.control.return
        foreach (var z in this.a) { break; }
        ^^^^^^^ @keyword.control.repeat
                 ^^^ @type.builtin
                     ^ @variable
                       ^^ @keyword.control.repeat
                          ^^^^ @variable.builtin
                               ^ @variable.other.member
                                    ^^^^^ @keyword.control.repeat
        switch (x) { case 'c': throw new Exception($"a{x:F}"); default: break; }
        ^^^^^^ @keyword.control.conditional
                ^ @variable
                     ^^^^ @keyword.control.conditional
                          ^^^ @constant.character
                               ^^^^^ @keyword.control.exception
                                     ^^^ @keyword.operator
                                         ^^^^^^^^^ @constructor
                                                   ^^^ @string
                                                       ^ @variable
                                                         ^ @string
                                                           ^ @string
                                                               ^^^^^^^ @keyword.control.conditional
                                                                        ^^^^^ @keyword.control.repeat
        Call(a?.h, typeof(Foo), nameof(x), x ?? true);
        ^^^^ @function
             ^ @variable.other.member
              ^ @operator
                ^ @variable.other.member
                   ^^^^^^ @keyword.operator
                          ^^^ @type
                                ^^^^^^ @keyword.operator
                                       ^ @variable
                                           ^ @variable
                                             ^^ @operator
                                                ^^^^ @constant.builtin.boolean
    }
}
enum Color { Red = 1 }
^^^^ @keyword.storage.type
     ^^^^^ @type
             ^^^ @type.enum.variant
                 ^ @operator
                   ^ @constant.numeric.integer
#region a
 ^^^^^^^ @keyword.directive
        ^ @string
#endregion
 ^^^^^^^^^ @keyword.directive
// note
^^^^^^^ @comment.line
