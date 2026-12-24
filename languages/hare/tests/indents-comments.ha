type a = struct {
	// below
	b: int,
};

fn c( // after
	d: int,
) void = {
	// below
	switch (d) {
	case 1 => // after
		e(
			// below
			f,
		);
          ^ 8
	case => // after
		if (g) {
			// below
			h;
		};
          ^ 8
	};
	let i = [ // after
		1,
	];
};
