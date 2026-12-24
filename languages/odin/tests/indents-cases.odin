package a

g :: proc() {
	switch a {
	case 1:
		b()
		c()
           ^ 8
	case 2:
		d()
		return
	case:
		e()
		f()
           ^ 8
	}
}
