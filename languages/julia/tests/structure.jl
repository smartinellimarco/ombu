# a
^^^ @comment.around
^^^ @comment.inside
struct A
^ @class.around +2
^ @definition.struct +2
^ @fold +2
       ^ @name
    b
    ^ @class.inside
end

function c(d, e)
^ @definition.function +2
^ @fold +2
^ @function.around +2
         ^ @name
           ^ @parameter.inside
           ^^ @parameter.around
              ^ @parameter.around
              ^ @parameter.inside
    f([1, 2])
    ^^^^^^^^^ @function.inside
      ^^^^^^ @parameter.around
      ^^^^^^ @parameter.inside
       ^ @entry.inside
       ^^ @entry.around
          ^ @entry.around
          ^ @entry.inside
end

g(h) = h
^ @name
^^^^^^^^ @definition.function
^^^^^^^^ @function.around
  ^ @parameter.around
  ^ @parameter.inside
       ^ @function.inside

@test g(1)
^^^^^^^^^^ @test.around
      ^^^^ @test.inside
        ^ @parameter.around
        ^ @parameter.inside
