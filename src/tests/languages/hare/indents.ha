type a = struct {
	b: int,
};

fn c(
	d: int,
) void = {
	switch (d) {
	case 1 =>
		e(
			f,
		);
//                                       ^ 8
	case =>
		if (g) {
			h;
		};
//                                       ^ 8
	};
	let i = [
		1,
	];
};
