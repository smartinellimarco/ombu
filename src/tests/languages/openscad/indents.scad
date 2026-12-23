module a(
	b
) {
	translate([
		1,
		2
	])
		cube(b);
	if (b) {
		c();
	}
	for (i = [0:1])
		d();
}
