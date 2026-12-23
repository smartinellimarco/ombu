# cython: language_level=3
^^^^^^^^^^^^^^^^^^^^^^^^^^ @keyword.directive
cimport numpy as np
^^^^^^^ @keyword.control.import
        ^^^^^ @namespace
              ^^ @keyword.control.import
from libc.math cimport sqrt
               ^^^^^^^ @keyword.control.import
include "x.pxi"
^^^^^^^ @keyword.control.import
DEF N = 10
^^^ @keyword.directive
    ^ @constant
IF UNAME == "Linux":
^^ @keyword.directive
    x = 1
ELSE:
^^^^ @keyword.directive
    pass
cdef extern from "math.h" nogil:
^^^^ @keyword.storage.type
     ^^^^^^ @keyword.storage.modifier
            ^^^^ @keyword.control.import
                          ^^^^^ @keyword.storage.modifier
    double cos(double x)
    ^^^^^^ @type.builtin
           ^^^ @function
                      ^ @variable.parameter
cdef int a = 1, *b
     ^^^ @type.builtin
         ^ @variable
                ^ @operator
cdef double[:, ::1] mv
ctypedef unsigned long ul
^^^^^^^^ @keyword.storage.type
         ^^^^^^^^^^^^^ @type.builtin
                       ^^ @type
cdef struct S:
     ^^^^^^ @keyword.storage.type
            ^ @type
    int y
        ^ @variable.other.member
cdef enum E:
     ^^^^ @keyword.storage.type
          ^ @type
    A = 1
    ^ @type.enum.variant
    B
    ^ @type.enum.variant
cdef class Foo(Bar):
     ^^^^^ @keyword.storage.type
           ^^^ @type
               ^^^ @type
    cdef readonly int n
         ^^^^^^^^ @keyword.storage.modifier
                      ^ @variable.other.member
    def __cinit__(self, int m=0):
        ^^^^^^^^^ @function.method
                  ^^^^ @variable.builtin
                            ^ @variable.parameter
        self.n = <int>m
             ^ @variable.other.member
                 ^ @punctuation.bracket
                     ^ @punctuation.bracket
                      ^ @variable.parameter
    cpdef double area(self) except -1:
    ^^^^^ @keyword.storage.type
                 ^^^^ @function.method
                      ^^^^ @variable.builtin
                            ^^^^^^ @keyword.control.exception
        return self.n
    cdef inline void f(self, Foo p) noexcept nogil:
         ^^^^^^ @keyword.storage.modifier
                ^^^^ @type.builtin
                             ^^^ @type
                                    ^^^^^^^^ @keyword.control.exception
                                             ^^^^^ @keyword.storage.modifier
        p.g(sizeof(int))
            ^^^^^^ @keyword.operator
def g(np.ndarray[np.int_t] arr, list l):
    ^ @function
         ^^^^^^^ @type
                                ^^^^ @type.builtin
    for i from 0 <= i < 10:
    ^^^ @keyword.control.repeat
          ^^^^ @keyword.control.repeat
                 ^^ @operator
        print(i)
        ^^^^^ @function.builtin
    v = new V()
        ^^^ @keyword.operator
    return NULL
           ^^^^ @constant.builtin
