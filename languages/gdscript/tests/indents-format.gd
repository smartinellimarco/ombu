func a(
		b: int,
		c: int
) -> void:
	var d := e(
			1,
			2
		)
	var f = [
		1,
		2,
	]
	g.h(PackedColorArray([
			1,
			2,
		]))
	g.h(1).i(
			2
		).j()
	if (
			a
			and b
	):
		pass
	a\
			.b()\
			.c()
	var i = a and \
			b
	if a and \
			b:
		pass
	elif c and \
			d:
		pass
	match a:
		1:
			d = [
				1, 2,
			]
#                                       ^ 12
	e(func():
			pass
		)
	d = (
			a
					.b()
					.c()
	)

enum J {
	K,
	L,
}

var m = {
	n = 1,
	o = [
		1,
	],
}
