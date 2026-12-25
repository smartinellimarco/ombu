A_DEPENDENCIES = \
	b \
	$(if $(C),d) \
	e

F = $(filter \
	g, \
	h)

include i \
	j

all: b \
	c
	d a \
		b
	d

export A

b:
	cd c && \
		d
