cdef extern from "a.h":
    int b(int c)

    ctypedef struct D:
        int e

cdef class F:
    cdef int g

    cdef int h(self, int i):
        if i:
            return 1
#                                       ^ 8
        return 0

IF J:
    k = 1
#                                       ^ 4
ELSE:
    k = 2
#                                       ^ 4

cdef enum L:
    M
    N
