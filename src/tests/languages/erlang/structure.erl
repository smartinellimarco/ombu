-module(a).
^^^^^^^^^^^ @definition.module
        ^ @name

% b
^^^ @comment.around
^^^ @comment.inside
-record(c, {d, e = 1}).
^^^^^^^^^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^^^^^^^^^ @definition.struct
        ^ @name
            ^ @entry.around
            ^ @entry.inside
               ^^^^^ @entry.around
               ^^^^^ @entry.inside

f(G, 1) ->
^ @name
^ @definition.function +1
^ @fold +1
^ @function.around +1
  ^ @parameter.inside
  ^^ @parameter.around
     ^ @parameter.around
     ^ @parameter.inside
        ^ @function.inside +1
    h(G, [1, 2]);
      ^ @parameter.inside
      ^^ @parameter.around
         ^^^^^^ @parameter.around
         ^^^^^^ @parameter.inside
          ^ @entry.inside
          ^^ @entry.around
             ^ @entry.around
             ^ @entry.inside
f(_, _) ->
^ @name
^ @definition.function +1
^ @fold +1
^ @function.around +1
  ^ @parameter.inside
  ^^ @parameter.around
     ^ @parameter.around
     ^ @parameter.inside
        ^ @function.inside +1
    ok.

i_test() ->
^ @definition.function +3
^ @fold +3
^ @function.around +3
^ @test.around +3
^^^^^^ @name
         ^ @function.inside +3
         ^ @test.inside +3
    case f(1, 2) of
    ^ @fold +2
           ^ @parameter.inside
           ^^ @parameter.around
              ^ @parameter.around
              ^ @parameter.inside
        1 -> ok
        ^^^^^^^ @entry.around
          ^^^^^ @entry.inside
    end.
