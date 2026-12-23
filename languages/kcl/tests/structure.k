import a
^ @fold +1
import b

schema Server:
^ @class.around +4
^ @definition.class +4
^ @fold +4
       ^^^^^^ @name
              ^ @class.inside +4
    """
    ^ @fold +2
    A server
    """
    name: str = "a"
    ^^^^^^^^^^^^^^^ @entry.around
                ^^^ @entry.inside

rule Small[max: int]:
^ @class.around +1
^ @definition.function +1
^ @fold +1
     ^^^^^ @name
           ^^^^^^^^ @parameter.around
           ^^^^^^^^ @parameter.inside
                     ^ @class.inside +1
    max < 1

port = 80
^^^^ @name
^^^^^^^^^ @definition.constant
^^^^^^^^^ @entry.around
       ^^ @entry.inside
run = lambda a, b {
^ @definition.constant +2
^ @definition.function +2
^ @entry.around +2
^^^ @name
      ^ @entry.inside +2
      ^ @fold +2
      ^ @function.around +2
             ^ @parameter.around
             ^ @parameter.inside
                ^ @parameter.around
                ^ @parameter.inside
    a(b)
      ^ @parameter.around
      ^ @parameter.inside
}
pod = Pod {
^ @definition.constant +6
^ @entry.around +6
^^^ @name
      ^ @entry.inside +6
          ^ @fold +6
    name = "a"
    ^^^^^^^^^^ @entry.around
           ^^^ @entry.inside
    if a:
    ^ @fold +3
        b = [
        ^ @entry.around +2
            ^ @entry.inside +2
            ^ @fold +2
            1
        ]
}
# one
^ @comment.around +1
^^^^^ @comment.inside
# two
^^^^^ @comment.inside
