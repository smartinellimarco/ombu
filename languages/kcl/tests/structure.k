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

schema Doc:
^ @class.around +12
^ @definition.class +12
^ @fold +12
       ^^^ @name
           ^ @class.inside +12
    """
    ^ @fold +2
    Double $$ are one $, "$$(A)" is "$(A)" and ${...} is text. Defaults to "".
    """

    any?: bool
    not?: int
    keys: lambda obj {
    ^ @entry.around +2
          ^ @entry.inside +2
          ^ @fold +2
          ^ @function.around +2
                 ^^^ @parameter.around
                 ^^^ @parameter.inside
        [k for k in obj]
    }

    check:
    ^ @fold +1
        all _, m in ms {f(m) if m } if ms
                          ^ @parameter.around
                          ^ @parameter.inside

schema Empty:
^ @class.around +3
^ @definition.class +3
^ @fold +3
       ^^^^^ @name
             ^ @class.inside +3
    a: str

    check:

schema Broken:
^ @class.around +5
^ @definition.class +5
^ @fold +5
       ^^^^^^ @name
              ^ @class.inside +5
    a: str

    check:
    ^ @fold +2
        matches(a, ^https?://.+$)
                ^ @parameter.around
                ^ @parameter.inside
                   ^^^^^^^^^^^^^ @parameter.around
                   ^^^^^^^^^^^^^ @parameter.inside
        len(a) >= 1
            ^ @parameter.around
            ^ @parameter.inside

schema After:
^ @class.around +1
^ @definition.class +1
^ @fold +1
       ^^^^^ @name
             ^ @class.inside +1
    a: str
