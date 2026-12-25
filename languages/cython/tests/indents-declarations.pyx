cdef extern from "a.h" namespace "b" nogil:
    cdef cppclass V[T](W):
        cppclass iterator:
            T& operator*()

        V() except +

    enum:
        A
        B

    struct C:
        int d

    int e(int f,
          int g)

cdef:
    int h
    double* i

ctypedef fused num:
    int
    double

cdef inline int j(
    int k,
    int l,
) except -1 nogil:
    cdef int[:, ::1] m = \
        n
    for i from 0 <= i < 3:
        pass
    with nogil:
        return <int> (
            k
        )

cdef class D(E) [object F, type G]:
    cdef:
        int o

    @staticmethod
    cdef int p():
        return 1

    property q:
        def __get__(self):
            return 1

IF A:
    cdef int r
ELIF B:
    cdef int s
ELSE:
    cdef int t

cpdef enum H:
    I = 1
    J
