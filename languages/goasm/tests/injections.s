#include "textflag.h" // TODO: a
^^^^^^^^^^^^^^^^^^^^^^ @goasm
                      ^^^^^^^^^^ @comment
#define SAVE \
^^^^^^^^^^^^^^ @goasm
	MOVQ AX, 0(SP); \
 ^^^^^^^^^^^^^^^^^ @goasm
	RET
 ^^^ @goasm
