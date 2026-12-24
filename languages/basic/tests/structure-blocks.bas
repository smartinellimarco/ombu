SUB a (b, c)
^ @definition.function +2
^ @fold +2
^ @function.around +2
    ^ @name
       ^ @parameter.inside
       ^^ @parameter.around
          ^ @parameter.around
          ^ @parameter.inside
  d 1, 2
  ^^^^^^ @function.inside
    ^ @parameter.inside
    ^^ @parameter.around
       ^ @parameter.around
       ^ @parameter.inside
END SUB
TYPE e
^ @class.around +2
^ @definition.struct +2
^ @fold +2
     ^ @name
  f AS LONG
  ^^^^^^^^^ @class.inside
  ^^^^^^^^^ @entry.around
  ^^^^^^^^^ @entry.inside
END TYPE
