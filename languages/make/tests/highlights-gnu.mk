obj-$(CONFIG_A)+=a.o
^^^^ @variable
      ^^^^^^^^ @variable
               ^^ @operator
                 ^^^ @string
B:::=$(call f,$(1)c,"d")
^ @variable
 ^^^^ @operator
       ^^^^ @function.builtin
            ^ @string
                ^ @variable
                  ^ @string
                    ^^^ @string
VPATH = src:../lib
^^^^^ @variable.builtin
      ^ @operator
        ^^^ @string.special.path
            ^^^^^^ @string.special.path
vpath %.c src
^^^^^ @keyword
      ^^^ @string.regexp
          ^^^ @string.special.path
load a.so
^^^^ @keyword.control.import
     ^^^^ @string.special.path
a.o b.o &:: $$(C) ; @d
^^^ @function
    ^^^ @function
               ^ @variable
                    ^ @operator
                     ^ @function
x: private export E = f
   ^^^^^^^ @keyword.storage.modifier
           ^^^^^^ @keyword.storage.modifier
                  ^ @variable
                    ^ @operator
                      ^ @string
$(D)/a: b/$(D)c
  ^ @variable
    ^^ @function
        ^^ @string.special.path
            ^ @variable
              ^ @string.special.path
ifeq ($(MAKECMDGOALS),)
^^^^ @keyword.control.conditional
        ^^^^^^^^^^^^ @variable.builtin
endif
^^^^^ @keyword.control.conditional
$(eval $(call g,h))
  ^^^^ @function.builtin
         ^^^^ @function.builtin
              ^ @string
                ^ @string
if !AMDEP
^^ @keyword.control.conditional
   ^^^^^^ @variable
else !AMDEP
^^^^ @keyword.control.conditional
     ^^^^^^ @variable
endif !AMDEP
^^^^^ @keyword.control.conditional
      ^^^^^^ @variable
.WAIT: .WAIT
^^^^^ @constant.builtin
       ^^^^^ @constant.builtin
define a.b =
^^^^^^ @keyword
       ^^^ @variable
           ^ @operator
define c
^^^^^^ @keyword
       ^ @variable
endef
^^^^^ @keyword
endef
^^^^^ @keyword
export define d
^^^^^^ @keyword.storage.modifier
       ^^^^^^ @keyword
              ^ @variable
endef
^^^^^ @keyword
e = $(file) $(shell f "$(g)" | h) # i
^ @variable
  ^ @operator
      ^^^^ @variable
              ^^^^^ @function.builtin
                    ^ @function
                      ^ @string
                         ^ @variable
                           ^^ @string
                             ^ @operator
                               ^ @function
                                  ^^^ @comment.line
