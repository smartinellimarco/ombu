(bind
  function: (id) @name) @definition.function

(field
  function: (fieldname
    (_) @name)) @definition.function

(document
  (local_bind
    (bind
      !function
      .
      (id) @name) @definition.variable))
