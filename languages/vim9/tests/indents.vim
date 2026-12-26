vim9script

def Foo(a: number, b = 1): number
  if a > b
    return a
  elseif a < b
    while true
      break
    endwhile
  else
    for x in range(a, b)
      echo x
    endfor
  endif
  try
    G()
  catch /b/
    echo 2
  finally
    echo 3
  endtry
  {
    var c = 1
  }
  return b
enddef

export abstract class A extends B implements C, D
  public static var x: number

  def new(this.x, this.y = 1)
    this.z = 2
  enddef

  abstract def Draw(): void

  static def F()
    G()
  enddef
endclass

interface I
  def Foo(a: number)
  var z: string
endinterface

enum Planet
  Earth(1, false),
  Jupiter

  var moons: number

  def Grow()
    this.moons += 1
  enddef
endenum

command -nargs=1 Foo {
  echo <q-args>
}

autocmd BufNewFile * ++once {
  echo 1
}

function Old()
  let a = 1
endfunction
