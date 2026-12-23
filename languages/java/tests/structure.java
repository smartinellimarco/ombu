// a
^^^^ @comment.around
^^^^ @comment.inside
class A<T> {
^ @class.around +13
^ @definition.class +13
      ^ @name
        ^ @parameter.around
        ^ @parameter.inside
           ^ @class.inside +13
           ^ @fold +13
  int b;
  ^^^^^^ @definition.field
      ^ @name

  @Test
  ^ @definition.method +3
  ^ @function.around +3
  ^ @test.around +3
  void c(int a, int b) {
       ^ @name
         ^^^^^ @parameter.inside
         ^^^^^^ @parameter.around
                ^^^^^ @parameter.around
                ^^^^^ @parameter.inside
                       ^ @fold +2
                       ^ @function.inside +2
                       ^ @test.inside +2
    d(1, 2);
      ^ @parameter.inside
      ^^ @parameter.around
         ^ @parameter.around
         ^ @parameter.inside
  }

  /* e */
  ^^^^^^^ @comment.around
  ^^^^^^^ @comment.inside
  enum E {
  ^ @class.around +3
  ^ @definition.enum +3
       ^ @name
         ^ @class.inside +3
         ^ @fold +3
    F,
    ^ @definition.constant
    ^ @entry.inside
    ^ @name
    ^^ @entry.around
    G;
    ^ @definition.constant
    ^ @entry.around
    ^ @entry.inside
    ^ @name
  }
}
