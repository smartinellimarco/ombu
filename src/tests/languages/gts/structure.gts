interface A { b: string }
^^^^^^^^^^^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.interface
          ^ @name
            ^^^^^^^^^^^^^ @class.inside
              ^^^^^^^^^ @entry.around
                 ^^^^^^ @entry.inside
class C extends D<A> {
^ @class.around +6
^ @definition.class +6
^ @fold +6
      ^ @name
                  ^ @parameter.around
                  ^ @parameter.inside
                     ^ @class.inside +6
                     ^ @fold +6
  e(f: number, g: number) { h(1); }
  ^ @name
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.method
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
    ^^^^^^^^^ @parameter.inside
    ^^^^^^^^^^ @parameter.around
               ^^^^^^^^^ @parameter.around
               ^^^^^^^^^ @parameter.inside
                          ^^^^^^^^^ @function.inside
                              ^ @parameter.around
                              ^ @parameter.inside

  <template>
  ^ @fold +2
  ^ @xml-element.around +2
            ^ @xml-element.inside +2
    i
  </template>
}
