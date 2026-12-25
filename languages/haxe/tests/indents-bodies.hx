class Z {
	function z() {
		if (a &&
			b)
			c();
		else if (d)
			e();
		else
			f();

		if (a) {
			b();
		} else
			c();

		while (a)
			b();

		for (i in 0...n)
			if (a)
				b();
			else
				c();

		do
			a();
		while (b);
		g();
	}
}
