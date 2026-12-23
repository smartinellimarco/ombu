import a
^ @fold +1
import b

/** c */
^^^^^^^^ @comment.around
^^^^^^^^ @comment.inside
class D extends E {
^ @class.around +4
^ @definition.class +4
^ @fold +4
      ^ @name
  F() { g = [1, 2] }
  ^ @name
  ^ @class.inside +2
  ^^^^^^^^^^^^^^^^^^ @definition.constructor
  ^^^^^^^^^^^^^^^^^^ @function.around
        ^^^^^^^^^^ @function.inside
             ^ @entry.inside
             ^^ @entry.around
                ^ @entry.around
                ^ @entry.inside

  predicate h(int i, int j) { this.k(i, j) }
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.method
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
            ^ @name
              ^^^^^ @parameter.inside
              ^^^^^^ @parameter.around
                     ^^^^^ @parameter.around
                     ^^^^^ @parameter.inside
                              ^^^^^^^^^^^^ @function.inside
                                     ^ @parameter.inside
                                     ^^ @parameter.around
                                        ^ @parameter.around
                                        ^ @parameter.inside
}

newtype L = M(int n)
^^^^^^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^^^^^^ @definition.type
        ^ @name
            ^ @name
            ^^^^^^^^ @class.inside
            ^^^^^^^^ @definition.constant
              ^^^^^ @parameter.around
              ^^^^^ @parameter.inside
