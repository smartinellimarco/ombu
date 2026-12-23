module a
    implicit none

    type :: b
        integer :: c
    contains
        procedure :: d
    end type b

    interface
        subroutine e(f)
            integer :: f
        end subroutine e
    end interface

contains

    subroutine g(h)
        integer :: h

        select case (h)
        case (1)
            print *, h
!                                       ^ 12
        case default
            h = 2
!                                       ^ 12
        end select

        if (h > 1) return

        if (h > 2) then
            h = 1
        else if (h > 1) then
            h = 2
        else
            h = 3
        end if

        do i = 1, 10
            where (j > 1)
                j = 1
            elsewhere
                j = 2
            end where
        end do
    end subroutine g
end module a
