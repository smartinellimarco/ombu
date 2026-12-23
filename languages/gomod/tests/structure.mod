// one
^ @comment.around +1
^ @fold +1
^^^^^^ @comment.inside
// two
^^^^^^ @comment.inside
require (
^ @fold +3
	golang.org/x/net v1.2.3
 ^^^^^^^^^^^^^^^^^^^^^^^ @entry.around
 ^^^^^^^^^^^^^^^^^^^^^^^ @entry.inside
	golang.org/x/text v1.2.3
 ^^^^^^^^^^^^^^^^^^^^^^^^ @entry.around
 ^^^^^^^^^^^^^^^^^^^^^^^^ @entry.inside
)
exclude golang.org/x/net v1.2.3
        ^^^^^^^^^^^^^^^^^^^^^^^ @entry.around
        ^^^^^^^^^^^^^^^^^^^^^^^ @entry.inside
