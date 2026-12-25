package a

type a struct {
	b interface {
		// c
		d()
	}
}

type b interface {
	c()
	d(e) f
}

var c = []byte(
	d,
)

const (
	d = `e
`
	e = `f
`
)

func e() {
	f :=
		`g
`
	g =
		h +
			i

	a.
		b().
		c(func() {
			d()
			e()
		}).
		f(func() {
			g()
		}).
		h(
			i,
			j...)

	a.b(
		c,
	).
		d().
		e()

	a.
		b().c(func() {
//                    ^ 12 eof
		d()
	})

	f(a.
		b().
		c(), d)

	a.b.
		c.
		d = e

	if g, h := i.(interface {
		j() error
	}); h {
		k()
	}

	switch a {
	case b:
		// c
	case d,
//         ^ 4 eof
		e:
		f()
		// g
	case h:
		i()

	// j
	case k:
		// l

		m()
//           ^ 8
	default:
		// n
	}

	select {
	case <-a:
		// b
	default:
		// c
	}
}

var f = []g{
	{`h
	i`, j, []k{
		l,
	}},
	{
		`h
i`,
		j,
	},
	{`h
i`, []j{
		k,
	}, l},
}
