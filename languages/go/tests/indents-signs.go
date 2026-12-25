package a

func b(c, d int) bool {
	e := "f" +
		"g" +
		"h"
	i(
		"j"+
			"k"+
			"l",
		e,
	)
	if c == 1 &&
		d == 2 &&
		c != d {
		return true
	}
	return c == d ||
		c == 3 ||
		d == 4
}
