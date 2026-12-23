# a
^^^ @comment.around
^^^ @comment.inside
B = "c"
^ @name
^^^^^^^ @definition.variable
^^^^^^^ @entry.around
    ^^^ @entry.inside
do_d() {
^ @definition.function +2
^ @fold +2
^ @function.around +2
^^^^ @name
    e
    ^ @function.inside
}
python do_f() {
^ @definition.function +2
^ @fold +2
^ @function.around +2
       ^^^^ @name
    g(1, 2)
    ^^^^^^^ @function.inside
      ^ @parameter.inside
      ^^ @parameter.around
         ^ @parameter.around
         ^ @parameter.inside
}
def h(i):
^ @definition.function +1
^ @fold +1
^ @function.around +1
    ^ @name
      ^ @parameter.around
      ^ @parameter.inside
    return i
    ^^^^^^^^ @function.inside
