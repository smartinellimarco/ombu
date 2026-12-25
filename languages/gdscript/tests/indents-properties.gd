var v: int:
	set(value):
		v = value
#                                       ^ 8
	get:
		return v

func f():
	match x:
		1:
			foo()
#                                       ^ 12
		_:
			return
#                                       ^ 8
	var a = [
		1,
		2,
	]
	if a:
		g(
				1
			)
	else:
		h
#                                       ^ 8
	return
