define A
	b $(1) \
		c
	$(d) \
		e
endef

define f
	define g
		h
	endef
endef
