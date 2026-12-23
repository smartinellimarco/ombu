class Gun extends Weapon {
	ammo = null;

	function fire(times) {
		if (times > 0) {
			a();
		} else if (times < 0) {
			b();
		} else {
			c();
		}
		switch (state) {
			case 1:
				d();
				break;
			default:
				e();
		}
		foreach (i, shot in shots) {
			shot.go(
				1,
				2
			);
		}
	}
}

function Gun::reload(amount)
{
	local settings = {
		name = "a",
		sizes = [
			1,
			2
		]
	};
	gun.onHit = function(target) {
		target.hurt();
	};
	try {
		f();
	} catch (e) {
		g();
	}
}

function long(
	first,
	second
	      ^ 4
) {
	return first;
}

class Old
{
	b = 1;
}

function count(list) {
	if (list == null)
		return 0;
	else if (list.len() == 1)
		return 1;
	else
		print(list);
	foreach (item in list)
		total += item;
	for (local i = 0; i < 3; i++)
		if (i == 2)
			total++;
	while (total > 9)
		total -= 1;
	return class {
		size = 1;
	};
}
