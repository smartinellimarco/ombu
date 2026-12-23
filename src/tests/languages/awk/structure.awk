function f(a, b) {
^ @fold +2
^ @function.around +2
           ^ @parameter.inside
           ^^^^ @parameter.around
              ^ @parameter.inside
                 ^ @fold +2
                 ^ @function.inside +2
  return a
}
{ f(1, 2) }
    ^ @parameter.inside
    ^^^^ @parameter.around
       ^ @parameter.inside
