package a

func g() {
	switch a {
	case 1:
		b()
		c()
           ^ 8
	case 2:
		d()
		return
              ^ 8
	default:
		e()
		f()
           ^ 8
	}
}
