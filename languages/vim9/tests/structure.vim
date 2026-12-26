vim9script
# What it is
^^^^^^^^^^^^ @comment.around
^^^^^^^^^^^^ @comment.inside
import autoload 'x.vim' as y

export def Foo(a: number, b = 1): number
       ^ @definition.function +6
       ^ @fold +6
       ^ @function.around +6
           ^^^ @name
               ^^^^^^^^^ @parameter.inside
               ^^^^^^^^^^ @parameter.around
                          ^^^^^ @parameter.around
                          ^^^^^ @parameter.inside
  var c = [1, 2]
  ^ @function.inside +4
           ^ @entry.inside
           ^^ @entry.around
              ^ @entry.around
              ^ @entry.inside
  if a
  ^ @fold +2
    return G(a, b)
             ^ @parameter.inside
             ^^ @parameter.around
                ^ @parameter.around
                ^ @parameter.inside
  endif
  return b
enddef

class A extends B
^ @class.around +6
^ @definition.class +6
^ @fold +6
      ^ @name
  public var x: number
  ^ @class.inside +4

  def Draw(): void
  ^ @definition.function +2
  ^ @fold +2
  ^ @function.around +2
      ^^^^ @name
    this.x = 1
    ^^^^^^^^^^ @function.inside
  enddef
endclass

interface I
^ @class.around +2
^ @definition.interface +2
^ @fold +2
          ^ @name
  def Draw(): void
  ^^^^^^^^^^^^^^^^ @class.inside
  ^^^^^^^^^^^^^^^^ @definition.method
  ^^^^^^^^^^^^^^^^ @function.around
      ^^^^ @name
endinterface

enum Planet
^ @class.around +3
^ @definition.enum +3
^ @fold +3
     ^^^^^^ @name
  Earth,
  ^^^^^ @entry.around
  Jupiter
  ^^^^^^^ @entry.around
endenum

type T = list<number>
^^^^^^^^^^^^^^^^^^^^^ @definition.type
     ^ @name

command -nargs=1 Foo {
^ @definition.macro +2
                 ^^^ @name
                     ^ @fold +2
  echo {a: 1}
        ^^^^ @entry.around
           ^ @entry.inside
}

var F = (x, y) => {
        ^ @function.around +2
         ^ @parameter.inside
         ^^ @parameter.around
            ^ @parameter.around
            ^ @parameter.inside
                  ^ @fold +2
                  ^ @function.inside +2
  return x
}
