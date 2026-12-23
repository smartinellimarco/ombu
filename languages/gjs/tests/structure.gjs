class A {
^ @class.around +6
^ @definition.class +6
^ @fold +6
      ^ @name
        ^ @class.inside +6
        ^ @fold +6
  b(c, d) { e(1); }
  ^ @name
  ^^^^^^^^^^^^^^^^^ @definition.method
  ^^^^^^^^^^^^^^^^^ @function.around
    ^ @parameter.inside
    ^^ @parameter.around
       ^ @parameter.around
       ^ @parameter.inside
          ^^^^^^^^^ @function.inside
              ^ @parameter.around
              ^ @parameter.inside

  <template>
  ^ @fold +2
  ^ @xml-element.around +2
            ^ @xml-element.inside +2
    f
  </template>
}
