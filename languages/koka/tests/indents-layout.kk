import async/evloop
                   ^ 0 eof
  [host=libc|jsnode] async/uv/evloop
  [host=jsweb]       async/web/evloop

extern import
  c[host=libc,os=windows] { syslib="user32"; library="uv" }

pub value type result<a>
                        ^ 0 eof
  con Error( error : a )
 // Read as if it was where the others are
  con Ok

pub extern get( r : ref<h>, ?hdiv : hdiv<h> ) : a
  c "k"

pub fun run( action : () -> e a ) : e a
  var result : some<a> list<a> := []
  tail fun collect( xs : list<a> )
    match xs
      Nil -> done
      std/list/Cons(x) -> x
                           ^ 6
  with fun current() 1
  with mask<ndet,div> in action()
  if ( result.is-nil )
    then ([],result)
                    ^ 2 eof
    else ( result
         , [1] )
  (match result
    Nil -> 1
  ).show
