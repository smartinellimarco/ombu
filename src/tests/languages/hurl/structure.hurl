# a
^ @definition.function +5
^ @fold +5
^ @function.around +5
^ @function.inside +5
^^^ @comment.around
^^^ @comment.inside
GET http://b.c
   ^^^^^^^^^^^ @name
d: e
^^^^ @entry.around
  ^^ @entry.inside
HTTP 200
[Asserts]
^ @fold +1
status == 200
^^^^^^^^^^^^^ @entry.around
^^^^^^^^^^^^^ @entry.inside
