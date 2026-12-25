function f() {
	local a = b
		.c()
		.d();

	a = b.c()
		.d();

	b.c(1)
		.d();

	return b
		.c();

	return b == c
		&& d;
}
