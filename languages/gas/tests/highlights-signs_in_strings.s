a:
^ @label
	.string "#b\n#include // c"
 ^^^^^^^ @keyword.directive
         ^^^ @string
            ^^ @constant.character.escape
              ^^^^^^^^^^^^^^ @string
