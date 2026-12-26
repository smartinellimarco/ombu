function Foo(a)
  if a
    return 1
  elseif b
    while 1
      break
    endwhile
  else
    return 2
  endif
  try
    echo 1
  catch /b/
    echo 2
  finally
    echo 3
  endtry
endfunction

augroup a
  autocmd BufRead * echo 1
augroup END

let a =
      \ 'b'
      \ .. 'c'

let b = [
      \ {
      \ 'a': 1,
      "\ comment
      \ },
      \ ]

function Bar(a,
      \ b)
  call G('a',
        \ 'b')
  let c = 1
endfunction

command! -nargs=1 Greet {
  var name = <q-args>
  if name == ''
    name = 'you'
  endif
}

def Baz(a: number)
  while a
    echo a
  endwhile
enddef
