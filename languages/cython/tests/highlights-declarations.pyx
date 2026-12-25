cdef class a.B(C) [object D, type E]:
^^^^ @keyword.storage.type
     ^^^^^ @keyword.storage.type
           ^ @namespace
             ^ @type
               ^ @type
                   ^^^^^^ @keyword.storage.type
                          ^ @type
                             ^^^^ @keyword.storage.type
                                  ^ @type
    pass
    ^^^^ @keyword.control
cdef public api int *a[3], b = 3
^^^^ @keyword.storage.type
     ^^^^^^ @keyword.storage.modifier
            ^^^ @keyword.storage.modifier
                ^^^ @type.builtin
                    ^ @operator
                     ^ @variable
                       ^ @constant.numeric.integer
                           ^ @variable
                             ^ @operator
                               ^ @constant.numeric.integer
cdef extern from "x.h" namespace "a::b" nogil:
^^^^ @keyword.storage.type
     ^^^^^^ @keyword.storage.modifier
            ^^^^ @keyword.control.import
                 ^^^^^ @string
                       ^^^^^^^^^ @keyword.storage.modifier
                                 ^^^^^^ @string
                                        ^^^^^ @keyword.storage.modifier
    cdef cppclass V "std::v"[T, A=*](W[T]) nogil:
    ^^^^ @keyword.storage.type
         ^^^^^^^^ @keyword.storage.type
                  ^ @type
                    ^^^^^^^^ @string
                             ^ @type.parameter
                                ^ @type.parameter
                                 ^^ @operator
                                     ^ @type
                                       ^ @type
                                           ^^^^^ @keyword.storage.modifier
        cppclass iterator:
        ^^^^^^^^ @keyword.storage.type
                 ^^^^^^^^ @type
            T& operator*()
            ^ @type
             ^ @operator
               ^^^^^^^^ @function
                       ^ @operator
            iterator operator++()
            ^^^^^^^^ @type
                     ^^^^^^^^^^ @function
            bint operator==(iterator)
            ^^^^ @type.builtin
                 ^^^^^^^^ @function
                         ^^ @operator
                            ^^^^^^^^ @type
        ctypedef T value_type
        ^^^^^^^^ @keyword.storage.type
                 ^ @type
                   ^^^^^^^^^^ @type
        V() except +
        ^ @function.method
            ^^^^^^ @keyword.control.exception
                   ^ @keyword.control.exception
        V(const V&) except +MemoryError
        ^ @function.method
          ^^^^^ @keyword.storage.modifier
                ^ @type
                 ^ @operator
                    ^^^^^^ @keyword.control.exception
                           ^ @keyword.control.exception
                            ^^^^^^^^^^^ @type
        void f(int (*cb)(void*, int) noexcept nogil) except *
        ^^^^ @type.builtin
             ^ @function.method
               ^^^ @type.builtin
                    ^ @operator
                     ^^ @variable.parameter
                         ^^^^ @type.builtin
                             ^ @operator
                                ^^^ @type.builtin
                                     ^^^^^^^^ @keyword.control.exception
                                              ^^^^^ @keyword.storage.modifier
                                                     ^^^^^^ @keyword.control.exception
                                                            ^ @keyword.control.exception
        T& operator[](size_t)
        ^ @type
         ^ @operator
           ^^^^^^^^ @function
                      ^^^^^^ @type.builtin
    enum:
    ^^^^ @keyword.storage.type
        A
        ^ @type.enum.variant
        B, C
        ^ @type.enum.variant
           ^ @type.enum.variant
    enum class E(int):
    ^^^^ @keyword.storage.type
         ^^^^^ @keyword.storage.type
               ^ @type
                 ^^^ @type.builtin
        D = 1
        ^ @type.enum.variant
          ^ @operator
            ^ @constant.numeric.integer
    struct s:
    ^^^^^^ @keyword.storage.type
           ^ @type
        unsigned long long x
        ^^^^^^^^^^^^^^^^^^ @type.builtin
                           ^ @variable.other.member
        char y[10]
        ^^^^ @type.builtin
             ^ @variable.other.member
               ^^ @constant.numeric.integer
    ctypedef int (*fn)(int, char*) except? -1
    ^^^^^^^^ @keyword.storage.type
             ^^^ @type.builtin
                  ^ @operator
                   ^^ @type
                       ^^^ @type.builtin
                            ^^^^ @type.builtin
                                ^ @operator
                                   ^^^^^^^ @keyword.control.exception
                                           ^ @operator
                                            ^ @constant.numeric.integer
    int g "c_g"(int, ...)
    ^^^ @type.builtin
        ^ @function
          ^^^^^ @string
                ^^^ @type.builtin
                     ^^^ @operator
    void h(s*)
    ^^^^ @type.builtin
         ^ @function
           ^ @type
            ^ @operator
cpdef enum F: X, Y
^^^^^ @keyword.storage.type
      ^^^^ @keyword.storage.type
           ^ @type
              ^ @type.enum.variant
                 ^ @type.enum.variant
cdef:
^^^^ @keyword.storage.type
    int i, j
    ^^^ @type.builtin
        ^ @variable
           ^ @variable
    double* p = <double*> malloc(10 * sizeof(double))
    ^^^^^^ @type.builtin
          ^ @operator
            ^ @variable
              ^ @operator
                 ^^^^^^ @type.builtin
                       ^ @operator
                          ^^^^^^ @function
                                 ^^ @constant.numeric.integer
                                    ^ @operator
                                      ^^^^^^ @keyword.operator
                                             ^^^^^^ @type.builtin
    const char* q
    ^^^^^ @keyword.storage.modifier
          ^^^^ @type.builtin
              ^ @operator
                ^ @variable
    (int, double) t
     ^^^ @type.builtin
          ^^^^^^ @type.builtin
                  ^ @variable
    list[int] l
    ^^^^ @type.builtin
         ^^^ @type.builtin
              ^ @variable
    object o = &p[0]
    ^^^^^^ @type.builtin
           ^ @variable
             ^ @operator
               ^ @operator
                ^ @variable
                  ^ @constant.numeric.integer
ctypedef fused num:
^^^^^^^^ @keyword.storage.type
         ^^^^^ @keyword.storage.type
               ^^^ @type
    int
    ^^^ @type.builtin
    double
    ^^^^^^ @type.builtin
    cnp.int_t
    ^^^ @namespace
        ^^^^^ @type
cdef num add(num a, num b=*) nogil:
^^^^ @keyword.storage.type
     ^^^ @type
         ^^^ @function
             ^^^ @type
                 ^ @variable.parameter
                    ^^^ @type
                        ^ @variable.parameter
                         ^^ @operator
                             ^^^^^ @keyword.storage.modifier
    with nogil:
    ^^^^ @keyword.control
         ^^^^^ @keyword.storage.modifier
        pass
        ^^^^ @keyword.control
    for i in range(3): pass
    ^^^ @keyword.control.repeat
        ^ @variable
          ^^ @keyword.control.repeat
             ^^^^^ @function.builtin
                   ^ @constant.numeric.integer
                       ^^^^ @keyword.control
    for 0 <= i < 3: pass
    ^^^ @keyword.control.repeat
        ^ @constant.numeric.integer
          ^^ @operator
             ^ @variable
               ^ @operator
                 ^ @constant.numeric.integer
                    ^^^^ @keyword.control
    for i from 10 > i >= 0 by 2:
    ^^^ @keyword.control.repeat
        ^ @variable
          ^^^^ @keyword.control.repeat
               ^^ @constant.numeric.integer
                  ^ @operator
                    ^ @variable
                      ^^ @operator
                         ^ @constant.numeric.integer
                           ^^ @keyword.control.repeat
                              ^ @constant.numeric.integer
        a = b
        ^ @variable.parameter
          ^ @operator
            ^ @variable.parameter
    if num is double:
    ^^ @keyword.control.conditional
       ^^^ @variable
           ^^ @keyword.operator
              ^^^^^^ @variable
        return <num?> a
        ^^^^^^ @keyword.control.return
                ^^^ @type
                   ^ @operator
                      ^ @variable.parameter
    cdef int[:, ::1] mv = arr
    ^^^^ @keyword.storage.type
         ^^^ @type.builtin
                  ^ @constant.numeric.integer
                     ^^ @variable
                        ^ @operator
                          ^^^ @variable
    cdef np.ndarray[np.int_t, ndim=2, mode="c"] n
    ^^^^ @keyword.storage.type
         ^^ @namespace
            ^^^^^^^ @type
                    ^^ @namespace
                       ^^^^^ @type
                              ^^^^ @variable.parameter
                                  ^ @operator
                                   ^ @constant.numeric.integer
                                      ^^^^ @variable.parameter
                                          ^ @operator
                                           ^^^ @string
                                                ^ @variable
    print(num.x, a[1:2], &a.b, -<int>a * 3)
    ^^^^^ @function.builtin
          ^^^ @variable
              ^ @variable.other.member
                 ^ @variable.parameter
                   ^ @constant.numeric.integer
                     ^ @constant.numeric.integer
                         ^ @operator
                          ^ @variable.parameter
                            ^ @variable.other.member
                               ^ @operator
                                 ^^^ @type.builtin
                                     ^ @variable.parameter
                                       ^ @operator
                                         ^ @constant.numeric.integer
    v = new vector[int](3)
    ^ @variable
      ^ @operator
        ^^^ @keyword.operator
            ^^^^^^ @type
                   ^^^ @type.builtin
                        ^ @constant.numeric.integer
    del v
    ^^^ @keyword.operator
        ^ @variable
def f(int a, char *b not None, object c=None, double[:] d=None, *args, int e, **kw) -> int: ...
^^^ @keyword.function
    ^ @function
      ^^^ @type.builtin
          ^ @variable.parameter
             ^^^^ @type.builtin
                  ^ @operator
                   ^ @variable.parameter
                     ^^^ @keyword.operator
                         ^^^^ @constant.builtin
                               ^^^^^^ @type.builtin
                                      ^ @variable.parameter
                                       ^ @operator
                                        ^^^^ @constant.builtin
                                              ^^^^^^ @type.builtin
                                                        ^ @variable.parameter
                                                         ^ @operator
                                                          ^^^^ @constant.builtin
                                                                ^ @operator
                                                                 ^^^^ @variable.parameter
                                                                       ^^^ @type.builtin
                                                                           ^ @variable.parameter
                                                                              ^^ @operator
                                                                                ^^ @variable.parameter
                                                                                    ^^ @operator
                                                                                       ^^^ @type.builtin
                                                                                            ^^^ @constant.builtin
@cython.cfunc
^ @attribute
 ^^^^^^ @variable
        ^^^^^ @attribute
def k(a: cython.int): pass
^^^ @keyword.function
    ^ @function
      ^ @variable.parameter
         ^^^^^^ @namespace
                ^^^ @type
                      ^^^^ @keyword.control
IF UNAME == "x":
^^ @keyword.directive
   ^^^^^ @constant
         ^^ @operator
            ^^^ @string
    cdef int z
    ^^^^ @keyword.storage.type
         ^^^ @type.builtin
             ^ @variable
ELIF B:
^^^^ @keyword.directive
     ^ @constant
    DEF C = 1
    ^^^ @keyword.directive
        ^ @constant
          ^ @operator
            ^ @constant.numeric.integer
ELSE:
^^^^ @keyword.directive
    include "a.pxi"
    ^^^^^^^ @keyword.control.import
            ^^^^^^^ @string
cdef inline bint less(a, b) noexcept with gil: return a < b
^^^^ @keyword.storage.type
     ^^^^^^ @keyword.storage.modifier
            ^^^^ @type.builtin
                 ^^^^ @function
                      ^ @variable.parameter
                         ^ @variable.parameter
                            ^^^^^^^^ @keyword.control.exception
                                     ^^^^^^^^ @keyword.storage.modifier
                                               ^^^^^^ @keyword.control.return
                                                      ^ @variable.parameter
                                                        ^ @operator
                                                          ^ @variable.parameter
from .a cimport (b as c, d)
^^^^ @keyword.control.import
      ^ @namespace
        ^^^^^^^ @keyword.control.import
                 ^ @variable
                   ^^ @keyword.control.import
                      ^ @variable
                         ^ @variable
from a cimport *
^^^^ @keyword.control.import
     ^ @namespace
       ^^^^^^^ @keyword.control.import
               ^ @operator
cimport a.b as c, d
^^^^^^^ @keyword.control.import
        ^ @namespace
          ^ @namespace
            ^^ @keyword.control.import
               ^ @namespace
                  ^ @namespace
cdef object __stdcall x
^^^^ @keyword.storage.type
     ^^^^^^ @type.builtin
            ^^^^^^^^^ @keyword.storage.modifier
                      ^ @variable
property y:
^^^^^^^^ @keyword.storage.type
         ^ @function.method
    def __get__(self): return 1
    ^^^ @keyword.function
        ^^^^^^^ @function
                ^^^^ @variable.builtin
                       ^^^^^^ @keyword.control.return
                              ^ @constant.numeric.integer
cdef api = 3
^^^^ @keyword.storage.type
     ^^^ @variable
         ^ @operator
           ^ @constant.numeric.integer
cdef class K:
^^^^ @keyword.storage.type
     ^^^^^ @keyword.storage.type
           ^ @type
    cdef dict __dict__
    ^^^^ @keyword.storage.type
         ^^^^ @type.builtin
              ^^^^^^^^ @variable.other.member
    cdef readonly int public
    ^^^^ @keyword.storage.type
         ^^^^^^^^ @keyword.storage.modifier
                  ^^^ @type.builtin
                      ^^^^^^ @variable.other.member
    cdef void f(self): pass
    ^^^^ @keyword.storage.type
         ^^^^ @type.builtin
              ^ @function.method
                ^^^^ @variable.builtin
                       ^^^^ @keyword.control
    @property
    ^^^^^^^^^ @attribute
    def x(self): return self.type
    ^^^ @keyword.function
        ^ @function.method
          ^^^^ @variable.builtin
                 ^^^^^^ @keyword.control.return
                        ^^^^ @variable.builtin
                             ^^^^ @variable.other.member
    @staticmethod
    ^^^^^^^^^^^^^ @attribute
    cdef int s(): return 1
    ^^^^ @keyword.storage.type
         ^^^ @type.builtin
             ^ @function.method
                  ^^^^^^ @keyword.control.return
                         ^ @constant.numeric.integer
    def __cinit__(self): pass
    ^^^ @keyword.function
        ^^^^^^^^^ @function.method
                  ^^^^ @variable.builtin
                         ^^^^ @keyword.control
