#!/usr/bin/env bats
^^^^^^^^^^^^^^^^^^^ @comment.around
^^^^^^^^^^^^^^^^^^^ @comment.inside

setup() {
^ @definition.function +2
^ @fold +2
^ @function.around +2
^^^^^ @name
        ^ @function.inside +2
  load a
       ^ @parameter.around
       ^ @parameter.inside
}

@test "b c" {
^ @definition.function +3
^ @fold +3
^ @test.around +3
      ^^^^^ @name
            ^ @test.inside +3
  run d
      ^ @parameter.around
      ^ @parameter.inside
  [ "$status" -eq 0 ]
}

@test e f { true; }
^^^^^^^^^^^^^^^^^^^ @definition.function
^^^^^^^^^^^^^^^^^^^ @test.around
      ^^^ @name
          ^^^^^^^^^ @test.inside
