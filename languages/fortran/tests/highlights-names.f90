module m
^^^^^^ @keyword.storage.type
       ^ @namespace
  use iso_c_binding, only: c_int
  ^^^ @keyword.control.import
      ^^^^^^^^^^^^^ @namespace
                     ^^^^ @keyword.control.import
  implicit none
  ^^^^^^^^ @keyword
           ^^^^ @keyword
  private
  ^^^^^^^ @keyword.storage.modifier
  integer, parameter :: n = 10
  ^^^^^^^ @type.builtin
           ^^^^^^^^^ @keyword.storage.modifier
                     ^^ @punctuation.delimiter
                        ^ @variable
                          ^ @operator
                            ^^ @constant.numeric
  type, public :: point
  ^^^^ @keyword.storage.type
        ^^^^^^ @keyword.storage.modifier
                  ^^^^^ @type
    real(kind=8) :: x = 1.0d0
    ^^^^ @type.builtin
                    ^ @variable.other.member
  contains
  ^^^^^^^^ @keyword
    procedure :: area
    ^^^^^^^^^ @keyword.function
                 ^^^^ @function.method
  end type point
  ^^^ @keyword.storage.type
      ^^^^ @keyword.storage.type
           ^^^^^ @type
contains
  !> doc
  ^^^^^^ @comment.line.documentation
  function f(a, b) result(r)
  ^^^^^^^^ @keyword.function
           ^ @function
             ^ @variable.parameter
                   ^^^^^^ @keyword.control.return
    integer, intent(in) :: a
             ^^^^^^ @keyword.storage.modifier
                    ^^ @keyword.storage.modifier
    if (a > 1 .and. .not. b == 'x') then
    ^^ @keyword.control.conditional
          ^ @operator
              ^^^^^ @keyword.operator
                    ^^^^^ @keyword.operator
                            ^^ @operator
                               ^^^ @string
                                    ^^^^ @keyword.control.conditional
      r(1) = sin(a) + 2
             ^^^ @function.builtin
                    ^ @operator
    else if (a .eq. 2) then
    ^^^^ @keyword.control.conditional
         ^^ @keyword.control.conditional
               ^^^^ @keyword.operator
      call g(a, k=1)
      ^^^^ @keyword.function
           ^ @function
                ^ @variable.parameter
    else
      return
      ^^^^^^ @keyword.control.return
    end if
    ^^^ @keyword.control.conditional
        ^^ @keyword.control.conditional
    do i = 1, 10
    ^^ @keyword.control.repeat
      cycle
      ^^^^^ @keyword.control.repeat
    end do
    ^^^ @keyword.control.repeat
        ^^ @keyword.control.repeat
    select case (a)
    ^^^^^^ @keyword.control.conditional
           ^^^^ @keyword.control.conditional
    case default
    ^^^^ @keyword.control.conditional
         ^^^^^^^ @keyword
      print *, p%x
      ^^^^^ @keyword
                ^ @punctuation.delimiter
                 ^ @variable.other.member
    end select
        ^^^^^^ @keyword.control.conditional
    s = .true.
        ^^^^^^ @constant.builtin.boolean
    100 continue
    ^^^ @label
        ^^^^^^^^ @keyword.control
  end function f
  ^^^ @keyword.function
      ^^^^^^^^ @keyword.function
               ^ @function
end module m
^^^ @keyword.storage.type
    ^^^^^^ @keyword.storage.type
           ^ @namespace
! note
^^^^^^ @comment.line
