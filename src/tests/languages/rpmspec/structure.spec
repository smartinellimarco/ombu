Name: a
^^^^^^^ @entry.around
      ^ @entry.inside
# b
^^^ @comment.around
^^^ @comment.inside
%build
^ @fold +1
^ @function.around +1
^^^^^^ @definition.section
^^^^^^ @name
c
^ @function.inside
%files
^ @class.around +1
^ @fold +1
d
