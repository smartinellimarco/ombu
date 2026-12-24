@(private)
Shape :: enum {
	Round,
	Square,
}

@builtin
make :: proc {
	make_slice,
}

@(export)
foreign import lib {
	"a",
}

add :: asm(a: u64) -> (r: u64) [a -> r] {
	add r, 1
}

name :: proc(s: Shape) -> string
//                              ^ 0
	where size_of(s) > 1 {
	switch s {
	case .Round:
		return "round"
//                  ^ 8
	case .Square, .Flat,
//                       ^ 8
	     .Long:
		return "square"
//                   ^ 8
	case:
		return ""
//             ^ 8
	}
}
