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
