define run
^^^^^^^^^^ @make
	$(Q)(echo "$(1)" && x)
 ^^^^ @make
     ^^^^^^^ @bash
            ^^^^ @make
                ^^^^^^^ @bash
	cc \
 ^^^^ @bash
		-c $$(pwd)
  ^^^ @bash
     ^ @make
      ^^^^^^ @bash
endef
^^^^^ @make
define lib
^^^^^^^^^^ @make
$(1): $(1).c
^^^^^^^^^^^^ @make
	ar $$@ $$(pwd)
 ^^^ @bash
    ^^^ @make
        ^^^^^^^ @make

define $(1)_all
^^^^^^^^^^^^^^^ @make
	run $$$$x
 ^^^^ @bash
     ^^^^^ @make
endef
^^^^^ @make
endef
^^^^^ @make
define plain
^^^^^^^^^^^^ @make
  @if [ -f "$(1)" ]; then \
  ^ @make
   ^^^^^^^^^ @bash
            ^^^^ @make
                ^^^^^^^^^^^ @bash
    x; \
    ^^^^ @bash
  fi
  ^^ @bash
endef
^^^^^ @make
define Package/a/postinst
^^^^^^^^^^^^^^^^^^^^^^^^^ @make
#!/bin/sh
^^^^^^^^^ @comment
[ -n "$${ROOT}" ] || exit 1
^^^^^^ @bash
      ^ @make
       ^^^^^^^^^^^^^^^^^^^^ @bash
endef
^^^^^ @make
define Package/a/description
^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @make
 if it is there
 ^^^^^^^^^^^^^^ @make
endef
^^^^^ @make
define Package/a/config
^^^^^^^^^^^^^^^^^^^^^^^ @make
	config A
 ^^^^^^^^ @kconfig
		bool "a"
  ^^^^^^^^ @kconfig
endef
^^^^^ @make
cmd_cc = $(CC) -c "$<"
^^^^^^^^^^^^^^ @make
               ^^^^ @bash
                   ^^ @make
                     ^ @bash
each = for i in $(1); do \
^^^^^^^ @make
       ^^^^^^^^^ @bash
                ^^^^ @make
                    ^^^^^^ @bash
	echo $${i\#a}; \
 ^^^^^ @bash
      ^ @make
       ^^^ @bash
          ^ @make
           ^^^^^^ @bash
done
^^^^ @bash
A = b; c
^^^^^^^^ @make
all:
^^^^ @make
	$(if $(V),echo "a";) \
 ^^^^^^^^^^^^^^^^^^^^ @make
                      ^ @bash
	cd $(D)b$(E) && $(MAKE)
 ^^^ @bash
    ^^^^ @make
        ^ @bash
         ^^^^ @make
              ^^^ @bash
                 ^^^^^^^ @make
	x "$$@" # $(F)
 ^^^ @bash
    ^ @make
     ^^^^ @bash
         ^^ @comment
           ^^^^ @make
