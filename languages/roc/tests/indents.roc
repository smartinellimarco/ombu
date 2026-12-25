app [main!] {
	pf: platform "main.roc",
	json: "json.roc",
}

import json.Json exposing [
	read,
	write,
]

Shape := [
	Circle(F64),
	Square({
		side : F64,
	}),
].{
	area = |shape| match shape {
		Circle(radius) => radius
		Square(side) =>
			side
		_ => {
			0.0
		}
	}
}

main! : List(Str) => Try({}, [
	Failed(Str),
])
main! = |args| {
	first =
		if args.is_empty() {
			"none"
		} else {
			"some"
		}
	size =
		if first == "a"
			1
		else if first == "b"
			2
		else
			3
	for arg in args {
		Stdout.line!(
			arg,
			size,
		)
	}
	text =
		\\one
		\\two
	tuple = (
		1,
		2,
	)
	{
		name: first,
		sizes: [
			1,
			2,
		],
	}
}

twice = |number|
	number * 2

shapes = |list|
	list.map(
		|shape| {
			shape.area()
		},
	)

joined = (
	twice(1) + 2
)

old = \input, start ->
	when input is
		Ok value ->
			total =
				List.len value
			total + 1
		Err _ if start > 0 -> 0
                               ^ 0 eof
		_ ->
			if start == 0 then
				1
			else
				start

expect
	total = old [1, 2]
                      ^ 0 eof
	total == 3

run = |form|
	form.a

Page := [].{
	render = |a, b|
		draw(a)

	empty = ||
		draw({})
}
