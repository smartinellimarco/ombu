// a
^^^^ @comment.around
^^^^ @comment.inside
class A(b: Int) {
^ @class.around +5
^ @definition.class +5
      ^ @name
        ^^^^^^ @parameter.around
        ^^^^^^ @parameter.inside
                ^ @class.inside +5
                ^ @fold +5
  val c = 1
  ^^^^^^^^^ @definition.constant
      ^ @name
  def d(e: Int, f: Int) = {
  ^ @definition.function +2
  ^ @function.around +2
      ^ @name
        ^^^^^^ @parameter.inside
        ^^^^^^^ @parameter.around
                ^^^^^^ @parameter.around
                ^^^^^^ @parameter.inside
                          ^ @fold +2
                          ^ @function.inside +2
    g(e, f)
      ^ @parameter.inside
      ^^ @parameter.around
         ^ @parameter.around
         ^ @parameter.inside
  }
}

enum E {
^ @class.around +2
^ @definition.enum +2
     ^ @name
       ^ @class.inside +2
       ^ @fold +2
  case F, G
       ^ @definition.constant
       ^ @entry.around
       ^ @entry.inside
       ^ @name
          ^ @definition.constant
          ^ @entry.around
          ^ @entry.inside
          ^ @name
}

test("x") {
^ @test.around +2
     ^^^ @parameter.around
     ^^^ @parameter.inside
          ^ @fold +2
          ^ @test.inside +2
  a
}
