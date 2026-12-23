module a;
^^^^^^^^^ @definition.module
       ^ @name
// b
^^^^ @comment.around
^^^^ @comment.inside
struct C
^ @class.around +6
^ @definition.struct +6
       ^ @name
{
^ @class.inside +5
^ @fold +5
    int d(int e, int f)
    ^ @definition.function +3
    ^ @definition.method +3
    ^ @function.around +3
        ^ @name
          ^^^^^ @parameter.inside
          ^^^^^^ @parameter.around
                 ^^^^^ @parameter.around
                 ^^^^^ @parameter.inside
    {
    ^ @fold +2
    ^ @function.inside +2
        return g(e, f);
                 ^ @parameter.inside
                 ^^ @parameter.around
                    ^ @parameter.around
                    ^ @parameter.inside
    }
}
unittest
^ @test.around +3
{
^ @fold +2
^ @test.inside +2
    h();
}
