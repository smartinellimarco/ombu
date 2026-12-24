fn main() {
	x := 1
	if x > 0 {
		println(x)
	}
}

@[if debug]
__global (
	a = 1
	b int
)

const c =
	2

struct A {
pub mut:
	a int
	b struct {
		c int
	}
}

fn b(a int,
	c int) {
	d := e.f(1,
		2) or {
		return
	}
	match a {
		1, 2 {
			g()
		}
		else {}
	}
	h := i
		.j()
		.k()
	l := m
		&& n
	asm amd64 {
		mov rax, 1
		; +r (a)
                ^ 8 eof
		  r (b)
		; memory
	}
	$if windows {
		#include "a.h"
                      ^ 0 eof
		#flag -lb
	}
	p := '
a
'
}
