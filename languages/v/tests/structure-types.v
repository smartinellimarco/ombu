interface A {
^ @class.around +2
^ @definition.interface +2
          ^ @name
            ^ @class.inside +2
            ^ @fold +2
	b(c int)
 ^ @name
 ^^^^^^^^ @definition.method
   ^^^^^ @parameter.around
   ^^^^^ @parameter.inside
}

enum C {
^ @class.around +3
^ @definition.enum +3
     ^ @name
       ^ @class.inside +3
       ^ @fold +3
	d
 ^ @entry.around
 ^ @entry.inside
	e = 1
 ^^^^^ @entry.around
 ^^^^^ @entry.inside
}

fn D.f[T](g T) {
^ @definition.method +6
^ @function.around +6
     ^ @name
       ^ @parameter.around
       ^ @parameter.inside
          ^^^ @parameter.around
          ^^^ @parameter.inside
               ^ @fold +6
               ^ @function.inside +6
	h({
  ^ @fold +4
   ^ @fold +2
   ^ @parameter.around +2
   ^ @parameter.inside +2
		'i': 1
  ^^^^^^ @entry.around
       ^ @entry.inside
	}, fn () {
    ^ @function.around +2
    ^ @parameter.around +2
    ^ @parameter.inside +2
          ^ @fold +2
          ^ @function.inside +2
		j()
	})
}

const k = 1
      ^ @name
      ^^^^^ @definition.constant

type L = A
^^^^^^^^^^ @definition.type
     ^ @name
