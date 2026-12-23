(asm_function
  name: (_) @name) @definition.function

(global_function
  name: (_) @name) @definition.function

(native_function
  name: (_) @name) @definition.function

(storage_function
  name: (_) @name) @definition.method

(global_constant
  name: (_) @name) @definition.constant

(storage_constant
  name: (_) @name) @definition.constant

(field
  name: (_) @name) @definition.field

(storage_variable
  name: (_) @name) @definition.field

(message
  name: (_) @name) @definition.struct

(struct
  name: (_) @name) @definition.struct

(contract
  name: (_) @name) @definition.class

(trait
  name: (_) @name) @definition.interface
