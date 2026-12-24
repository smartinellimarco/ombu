package a

pair :: proc() -> (int, bool) {
^ @definition.function +2
^ @function.around +2
^^^^ @name
                              ^ @fold +2
                              ^ @function.inside +2
	return 1, true
}

both :: proc() -> (a, b: int)
^^^^ @name
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.function

add :: asm(a: u64) -> (r: u64) [a -> r] {
^ @definition.function +2
^ @function.around +2
^^^ @name
       ^ @fold +2
           ^^^^^^ @parameter.around
           ^^^^^^ @parameter.inside
	add r, 1
 ^^^^^^^^ @function.inside
}

make :: proc {
^ @definition.function +3
^ @fold +3
^ @function.around +3
^^^^ @name
	make_slice,
	make_map where MAPS,
}

Node :: struct($K: typeid, $D: Way = .Both) #align (8) {
^ @class.around +2
^ @definition.struct +2
^ @fold +2
^^^^ @name
	next: ^Node,
 ^^^^^^^^^^^ @entry.around
 ^^^^^^^^^^^ @entry.inside
}

Some :: union #no_nil {
^ @class.around +3
^ @definition.type +3
^ @fold +3
^^^^ @name
	[]cstring,
	int,
}

text := """
a "b"
"""

raw := ```
a `b`
```

f :: proc(p: proc(x: int) -> int = proc(x: int) -> int { return x }) {
^ @name
^ @definition.function +18
^ @function.around +18
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @parameter.around
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @parameter.inside
                  ^^^^^^ @parameter.around
                  ^^^^^^ @parameter.inside
                                        ^^^^^^ @parameter.around
                                        ^^^^^^ @parameter.inside
                                                                     ^ @fold +18
                                                                     ^ @function.inside +18
	xs: [dynamic; 4]int
	n: = 0o0_100
	if p != nil do #partial switch v in x {
                         ^ @fold +2
	case ^A:
	}
	data.task = task
	{
 ^ @fold +2
		g()
	}
	loop: #reverse for x in xs {
                            ^ @fold +1
	}
	#unroll (4) for x in xs {
                         ^ @fold +1
	}
	call(on = proc(a: int) {
 ^ @fold +2
      ^ @parameter.around +2
      ^ @parameter.inside +2
                ^^^^^^ @parameter.around
                ^^^^^^ @parameter.inside
                        ^ @fold +2
		g()
	})
	ys := []T{proc() {}, 2}
}

state := struct {
         ^ @fold +4
	n: int,
 ^^^^^^ @entry.around
 ^^^^^^ @entry.inside
}{
	n = 1,
 ^^^^^ @entry.around
     ^ @entry.inside
}

Pos :: union($N: int) where N > 0 {
^ @class.around +2
^ @definition.type +2
^ @fold +2
^^^ @name
	int,
}
