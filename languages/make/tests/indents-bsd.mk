.if defined(A) && \
    defined(B)
C = a
. for i in ${C} \
    b
D += ${i}
. endfor
.else
C != a \
    b
.endif

all: ${C}
	a
.if ${C} == a
	b
.else
	c && \
	    d
.endif
	e
.if A
f:
	g
.endif

h:
	i
