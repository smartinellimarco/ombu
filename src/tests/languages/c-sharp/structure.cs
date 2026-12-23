// a
^^^^ @comment.around
^^^^ @comment.inside
namespace N
^ @definition.module +18
          ^ @name
{
^ @fold +17
    class A
    ^ @class.around +9
    ^ @definition.class +9
          ^ @name
    {
    ^ @class.inside +8
    ^ @fold +8
        [Test]
        ^ @definition.method +4
        ^ @function.around +4
        ^ @test.around +4
        public int B(int a, int b)
                   ^ @name
                     ^^^^^ @parameter.inside
                     ^^^^^^ @parameter.around
                            ^^^^^ @parameter.around
                            ^^^^^ @parameter.inside
        {
        ^ @fold +2
        ^ @function.inside +2
        ^ @test.inside +2
            return C(1, b => b);
                     ^ @parameter.inside
                     ^^ @parameter.around
                        ^^^^^^ @function.around
                        ^^^^^^ @parameter.around
                        ^^^^^^ @parameter.inside
                             ^ @function.inside
        }

        int D { get => 1; }
        ^^^^^^^^^^^^^^^^^^^ @definition.field
        ^^^^^^^^^^^^^^^^^^^ @function.around
            ^ @name
              ^^^^^^^^^^^^^ @function.inside
                ^^^^^^^^^ @function.around
                    ^^^^ @function.inside
    }

    enum E
    ^ @class.around +4
    ^ @definition.enum +4
         ^ @name
    {
    ^ @class.inside +3
    ^ @fold +3
        F,
        ^ @entry.around
        ^ @entry.inside
        G,
        ^ @entry.around
        ^ @entry.inside
    }
}
