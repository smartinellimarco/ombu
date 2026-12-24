module a(
	// below
	b
) { // after
	translate([
		// below
		1,
		2
	]) // after
		cube(b);
	if (b) {
		// below
		c();
	}
	for (i = [0:1]) // after
		d();
}
