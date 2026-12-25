module m
    use k, only: a, &
        b
    type(t), parameter, public :: a = &
        t("x", &
        1.0, 2.0)
    public :: a, &
        b
contains
    subroutine s(a, &
        b)
        integer, intent(in) :: a, &
            b
        call check(all(abs(cov(x2, 1) - reshape([ &
            1.0, 2.0 &
            , 3.0], &
            [2, 2])) < tol) &
            , 'x')
        x = [ &
            t("a", b), &
            t("c", d) &
            ]
        x => a % &
            b
        if (a > b .and. &
            c) then
            d = 1
        end if
        if (a > b) &
            error stop 'x' // &
                'y'
        write(u, '(a)') 'x' // &
            'y', &
            z
        write(u, '(a)') 'z'
        call f(a, & ! one
            ! two
            & b, &
            & c)
        allocate(a(1), &
            b(2))
        d = 1
    end subroutine s
end module m
