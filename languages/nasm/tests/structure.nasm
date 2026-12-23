; a
^^^ @comment.around
^^^ @comment.inside
%macro b 1
^ @definition.macro +2
^ @fold +2
^ @function.around +2
       ^ @name
  mov eax, 1
  ^^^^^^^^^^ @function.inside
      ^^^ @parameter.inside
      ^^^^ @parameter.around
           ^ @parameter.around
           ^ @parameter.inside
%endmacro
struc c
^ @class.around +2
^ @definition.struct +2
^ @fold +2
      ^ @name
  .d: resd 1
  ^^^^^^^^^^ @class.inside
endstruc
e:
^ @name
^^ @definition.function
