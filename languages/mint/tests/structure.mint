// one
^ @comment.around +1
^ @fold +1
^^^^^^ @comment.inside
// two
^^^^^^ @comment.inside
component Main {
^ @class.around +12
^ @definition.class +12
          ^^^^ @name
               ^ @fold +12
  property name : String
  ^ @class.inside +10
  ^^^^^^^^^^^^^^^^^^^^^^ @definition.field
           ^^^^ @name

  style root {
  ^ @definition.field +2
        ^^^^ @name
             ^ @fold +2
    color: red;
    ^^^^^^^^^^^ @entry.around
           ^^^ @entry.inside
  }

  fun render (a : String, b : Html) : Html {
  ^ @definition.function +4
  ^ @function.around +4
      ^^^^^^ @name
              ^^^^^^^^^^ @parameter.around
              ^^^^^^^^^^ @parameter.inside
                          ^^^^^^^^ @parameter.around
                          ^^^^^^^^ @parameter.inside
                                           ^ @fold +4
    <div class="a">
    ^ @fold +2
    ^ @function.inside +2
         ^^^^^^^^^ @entry.around
               ^^^ @entry.inside
      call(a, b)
           ^ @parameter.around
           ^ @parameter.inside
              ^ @parameter.around
              ^ @parameter.inside
    </div>
  }
}

store Users {
^ @class.around +2
^ @definition.module +2
      ^^^^^ @name
            ^ @fold +2
  state all : Array(String) = []
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @class.inside
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.field
        ^^^ @name
}

type User {
^ @class.around +2
^ @definition.type +2
     ^^^^ @name
          ^ @fold +2
  name : String
}

suite "User" {
^ @definition.module +4
      ^^^^^^ @name
             ^ @fold +4
  test "has a name" {
  ^ @definition.function +2
  ^ @test.around +2
       ^^^^^^^^^^^^ @name
                    ^ @fold +2
    true
    ^^^^ @test.inside
  }
}
