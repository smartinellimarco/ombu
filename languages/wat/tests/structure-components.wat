(component $a
^ @class.around +5
^ @definition.module +5
^ @fold +5
           ^ @class.inside +4
           ^^ @name
  (type $b (record
  ^ @class.around +2
  ^ @definition.type +2
  ^ @fold +2
        ^^ @name
           ^ @class.inside +2
           ^ @fold +2
    (field "c" u8)
    ^^^^^^^^^^^^^^ @entry.around
    ^^^^^^^^^^^^^^ @entry.inside
  ))
  (func $d)
  ^^^^^^^^^ @definition.function
        ^^ @name
)
