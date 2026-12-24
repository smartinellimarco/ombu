(object) @class.around

(object
  [
    (object)
    (property)
  ]+ @class.inside)

(property
  value: (_) @entry.inside) @entry.around

(item) @entry.around

(item
  (property)+ @entry.inside)
