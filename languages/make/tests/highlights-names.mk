CC := gcc # note
^^ @variable.builtin
   ^^ @operator
      ^^^ @string
          ^^^^^^ @comment.line
SRC = $(wildcard *.c) $(CC:%=a)
^^^ @variable
      ^ @punctuation.special
       ^ @punctuation.bracket
        ^^^^^^^^ @function.builtin
                 ^^^ @string
                    ^ @punctuation.bracket
                        ^^ @variable.builtin
                           ^ @string.regexp
                             ^ @string
include a.mk
^^^^^^^ @keyword.control.import
        ^^^^ @string.special.path
.PHONY: all
^^^^^^ @constant.builtin
foo.o: foo.c
^^^^^ @function
all: foo.o $(SRC) | dir
^^^ @function
   ^ @punctuation.delimiter
     ^^^^^ @function
             ^^^ @variable
                  ^ @punctuation.delimiter
                    ^^^ @string.special.path
	@echo "$@" $(CC) \
 ^ @operator
  ^^^^ @function.builtin
       ^ @string
              ^^ @variable.builtin
	  $<
   ^ @punctuation.special
%.o: %.c
^^^ @string.regexp
     ^^^ @string.regexp
	-rm x
 ^ @operator
ifeq ($(A),b)
^^^^ @keyword.control.conditional
      ^ @punctuation.special
        ^ @variable
           ^ @string
x += 1
else
^^^^ @keyword.control.conditional
endif
^^^^^ @keyword.control.conditional
define foo
^^^^^^ @keyword
       ^^^ @variable
abc
^^^ @string
endef
^^^^^ @keyword
export A = $(shell ls -l)
^^^^^^ @keyword.storage.modifier
       ^ @variable
             ^^^^^ @function.builtin
                   ^^ @function
V != ls
^ @variable
  ^^ @operator
     ^^ @function
