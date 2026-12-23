struct Wave {
	vec2 direction;
	float height;
};

float height(vec2 place, float time) {
	float total = 0.0;
	float rest =
		total + 1.0;
	for (int i = 0; i < 4; i++) {
		if (total > 1.0) {
			total = 0.0;
		} else if (total < 0.0) {
			total = 1.0;
		} else {
			continue;
		}
	}
#ifdef FAST
	return 1.0;
#endif
	if (total > 1.0)
		return total;
	else
		return rest;
	while (total > 1.0)
		total -= 1.0;
	switch (kind) {
		case 1:
			total = 1.0;
			break;
		default:
			total = 2.0;
	}
	return smoothstep(
		0.0,
		1.0,
		total
	);
}

float long(
	vec2 first,
	vec2 second
) {
	return 1.0;
}

float sum(float first) {
	return first +
		1.0;
}
