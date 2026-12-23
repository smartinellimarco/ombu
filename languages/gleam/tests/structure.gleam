// a
^^^^ @comment.around
^^^^ @comment.inside
pub type A {
^ @class.around +3
^ @definition.type +3
^ @fold +3
         ^ @name
  B(c: Int)
  ^ @name
  ^ @class.inside +1
  ^^^^^^^^^ @definition.constant
  ^^^^^^^^^ @entry.around
  ^^^^^^^^^ @entry.inside
    ^^^^^^ @parameter.around
    ^^^^^^ @parameter.inside
  D
  ^ @definition.constant
  ^ @entry.around
  ^ @entry.inside
  ^ @name
}

pub fn e(f: Int, g: Int) {
^ @definition.function +2
^ @fold +2
^ @function.around +2
       ^ @name
         ^^^^^^ @parameter.inside
         ^^^^^^^ @parameter.around
                 ^^^^^^ @parameter.around
                 ^^^^^^ @parameter.inside
                         ^ @fold +2
                         ^ @function.inside +2
  h(f, [1, 2])
    ^ @parameter.inside
    ^^ @parameter.around
       ^^^^^^ @parameter.around
       ^^^^^^ @parameter.inside
        ^ @entry.inside
        ^^ @entry.around
           ^ @entry.around
           ^ @entry.inside
}

pub fn i_test() {
^ @definition.function +5
^ @fold +5
^ @function.around +5
^ @test.around +5
       ^^^^^^ @name
                ^ @fold +5
                ^ @function.inside +5
                ^ @test.inside +5
  case 1 {
  ^ @fold +3
    1 -> 2
    ^^^^^^ @entry.around
         ^ @entry.inside
    _ -> 3
    ^^^^^^ @entry.around
         ^ @entry.inside
  }
}
