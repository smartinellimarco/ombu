# one
^ @comment.around +1
^ @fold +1
^^^^^ @comment.inside
# two
^^^^^ @comment.inside
A = 1
^ @name
^^^^^ @definition.variable
^^^^^ @entry.around
    ^ @entry.inside
all: a b
^ @definition.function +2
^ @fold +2
^ @function.around +2
^^^ @name
     ^ @parameter.around
     ^ @parameter.inside
       ^ @parameter.around
       ^ @parameter.inside
        ^ @function.inside +2
	echo a
      ^ @parameter.around
      ^ @parameter.inside
	echo b
      ^ @parameter.around
      ^ @parameter.inside
define foo
^ @definition.function +2
^ @fold +2
^ @function.around +2
       ^^^ @name
abc
^^^ @function.inside
endef
ifeq ($(A),b)
^ @class.around +2
^ @fold +2
x += 1
^^^^^^ @class.inside
^^^^^^ @entry.around
     ^ @entry.inside
endif
