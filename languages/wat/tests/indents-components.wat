(component
  (import "a" (instance $b
    (export "c" (func (param "d" string)))
  ))
  (type $e (record
    (field "f" u8)
    (field "g" (option u8))
  ))
  (core instance $h (instantiate $i
    (with "j" (instance
      (export "k" (func $l))
    ))
  ))
)
