(function
  (lhs
    (funvar
      subject: (loname) @name))) @definition.function

(data
  name: (data_name) @name) @definition.type

(data_body
  (signature
    name: (caname) @name) @definition.constant)

(record
  name: (record_name) @name) @definition.struct

(interface
  (interface_head
    name: (interface_name) @name)) @definition.interface

(module
  name: (_) @name) @definition.module
