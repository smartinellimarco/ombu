(class_definition
  .
  (name) @name) @definition.class

(constructor
  (method_definition
    .
    (name) @name)) @definition.constructor

[
  (class_body
    (getter_definition
      .
      (name) @name) @definition.method)
  (class_body
    (method_definition
      .
      (name) @name) @definition.method)
  (class_body
    (setter_definition
      .
      (name) @name) @definition.method)
  (static_method_definition
    (method_definition
      .
      (name) @name)) @definition.method
]
