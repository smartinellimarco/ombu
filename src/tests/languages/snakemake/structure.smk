rule a:
^ @class.around +3
^ @definition.class +3
^ @fold +3
     ^ @name
    input: "b", "c"
    ^ @class.inside +2
    ^^^^^^^^^^^^^^^ @entry.around
           ^^^ @parameter.inside
           ^^^^ @parameter.around
           ^^^^^^^^ @entry.inside
                ^^^ @parameter.around
                ^^^ @parameter.inside
    run:
    ^ @entry.around +1
    ^ @fold +1
        d()
        ^^^ @entry.inside
