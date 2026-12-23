*** Test Cases ***
^ @fold +3
A
^ @name
^ @definition.method +2
^ @fold +2
^ @test.around +2
    B    c    d
    ^ @test.inside +1
         ^ @parameter.around
         ^ @parameter.inside
              ^ @parameter.around
              ^ @parameter.inside

*** Keywords ***
^ @fold +2
E
^ @name
^ @definition.function +1
^ @fold +1
^ @function.around +1
    F    ${g}
    ^^^^^^^^^ @function.inside
         ^^^^ @parameter.around
         ^^^^ @parameter.inside
