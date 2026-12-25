.for i in a b
^ @class.around +7
^ @fold +7
all: ${i}
^^^ @name
^^^^^^^^^ @definition.function
^^^^^^^^^ @function.around
     ^^^^ @parameter.around
     ^^^^ @parameter.inside
.  if A
^ @class.around +4
^ @fold +4
	echo ${i}
      ^^^^ @parameter.around
      ^^^^ @parameter.inside
.  else
	echo
.  endif
.endfor
