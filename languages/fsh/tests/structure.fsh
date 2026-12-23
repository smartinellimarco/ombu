Alias: a = http://b
^ @fold +1
^^^^^^^^^^^^^^^^^^^ @definition.constant
^^^^^^^^^^^^^^^^^^^ @entry.around
       ^ @name
           ^^^^^^^^ @entry.inside
Alias: c = http://d
^^^^^^^^^^^^^^^^^^^ @definition.constant
^^^^^^^^^^^^^^^^^^^ @entry.around
       ^ @name
           ^^^^^^^^ @entry.inside

RuleSet: E(f, g)
^ @definition.macro +1
^ @fold +1
^ @function.around +1
         ^ @name
          ^ @function.inside +1
           ^ @parameter.inside
           ^^ @parameter.around
              ^ @parameter.around
              ^ @parameter.inside
* h = 1
^^^^^^^ @entry.around
      ^ @entry.inside

Profile: I
^ @class.around +5
^ @definition.class +5
^ @fold +5
         ^ @name
Parent: J
^ @class.inside +4
^^^^^^^^^ @entry.around
        ^ @entry.inside
* insert E(1, 2)
           ^ @parameter.inside
           ^^ @parameter.around
              ^ @parameter.around
              ^ @parameter.inside
* k contains
^ @fold +2
    l 0..1 and
    ^^^^^^ @entry.around
    ^^^^^^ @entry.inside
    m 1..1
    ^^^^^^ @entry.around
    ^^^^^^ @entry.inside

Instance: N
^^^^^^^^^^^ @class.around
^^^^^^^^^^^ @definition.constant
          ^ @name
Extension: O
^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^ @definition.class
           ^ @name
CodeSystem: P
^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^ @definition.enum
            ^ @name
ValueSet: Q
^^^^^^^^^^^ @class.around
^^^^^^^^^^^ @definition.enum
          ^ @name
Invariant: R
^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^ @definition.function
           ^ @name
Mapping: S
^^^^^^^^^^ @class.around
^^^^^^^^^^ @definition.module
         ^ @name
Logical: T
^^^^^^^^^^ @class.around
^^^^^^^^^^ @definition.struct
         ^ @name
Resource: U
^^^^^^^^^^^ @class.around
^^^^^^^^^^^ @definition.struct
          ^ @name
