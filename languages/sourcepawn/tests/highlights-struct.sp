public SharedPlugin a =
^^^^^^ @keyword.storage.modifier
       ^^^^^^^^^^^^ @type
                    ^ @variable
                      ^ @operator
{
	b = "c",
 ^ @variable.other.member
   ^ @operator
     ^^^ @string
#if defined D
^^^ @keyword.directive
    ^^^^^^^ @keyword.operator
            ^ @variable
	e = 1
 ^ @variable.other.member
   ^ @operator
     ^ @constant.numeric.integer
#else
^^^^^ @keyword.directive
	e = 0
 ^ @variable.other.member
   ^ @operator
     ^ @constant.numeric.integer
#endif
^^^^^^ @keyword.directive
};
