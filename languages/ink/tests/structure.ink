VAR a = 1
^^^^^^^^^ @definition.constant
^^^^^^^^^ @entry.around
    ^ @name
        ^ @entry.inside
LIST b = c, d
^^^^^^^^^^^^^ @definition.type
^^^^^^^^^^^^^ @entry.around
     ^ @name
         ^ @entry.inside
         ^^ @entry.around
         ^^^^ @entry.inside
            ^ @entry.around
            ^ @entry.inside
== e ==
^ @class.around +9
^ @definition.section +9
^ @fold +9
   ^ @name
// f
^ @fold +2
^ @class.inside +8
^^^^ @comment.around
^^^^ @comment.inside
* g
  h
- i
^ @fold +3
{ a:
^ @fold +2
  j
}
= k
^ @class.around +1
^ @definition.section +1
^ @fold +1
  ^ @name
l
^ @class.inside
== function m(n, o) ==
^ @definition.function +1
^ @fold +1
^ @function.around +1
            ^ @name
              ^ @parameter.inside
              ^^ @parameter.around
                 ^ @parameter.around
                 ^ @parameter.inside
~ return p(n, o)
^^^^^^^^^^^^^^^^ @function.inside
           ^ @parameter.inside
           ^^ @parameter.around
              ^ @parameter.around
              ^ @parameter.inside
