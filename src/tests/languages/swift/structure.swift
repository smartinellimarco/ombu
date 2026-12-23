// a
^^^^ @comment.around
^^^^ @comment.inside
class A {
^ @class.around +6
^ @definition.class +6
      ^ @name
        ^ @class.inside +6
        ^ @fold +6
  let b = 1
  ^^^^^^^^^ @definition.constant
      ^ @name

  func testC(d: Int, e: Int) {
  ^ @definition.function +2
  ^ @function.around +2
  ^ @test.around +2
       ^^^^^ @name
             ^^^^^^ @parameter.around
             ^^^^^^ @parameter.inside
                     ^^^^^^ @parameter.around
                     ^^^^^^ @parameter.inside
                             ^ @fold +2
                             ^ @function.inside +2
                             ^ @test.inside +2
    f(1, g: 2)
      ^ @parameter.inside
      ^^ @parameter.around
         ^^^^ @parameter.around
         ^^^^ @parameter.inside
  }
}

enum H {
^ @class.around +2
^ @definition.enum +2
     ^ @name
       ^ @class.inside +2
       ^ @fold +2
  case i
  ^^^^^^ @definition.constant
  ^^^^^^ @entry.around
  ^^^^^^ @entry.inside
       ^ @name
}
