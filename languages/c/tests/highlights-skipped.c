int a;
^^^ @type.builtin
    ^ @variable
#if 0 // what follows isn't read
^^^ @keyword.directive
    ^ @constant.numeric.integer
      ^^^^^^^^^^^^^^^^^^^^^^^^^^ @comment.line
It's text, with "one quote and [ a bracket
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @comment.block
#ifdef B
^^^^^^^^ @comment.block
#else
^^^^^ @comment.block
#endif
^^^^^^ @comment.block
#else
^^^^^ @keyword.directive
int b;
^^^ @type.builtin
    ^ @variable
#endif
^^^^^^ @keyword.directive
int c[] = {
^^^ @type.builtin
    ^ @variable
        ^ @operator
    1,
    ^ @constant.numeric.integer
#if 0
^^^ @keyword.directive
    ^ @constant.numeric.integer
    2,
    ^^ @comment.block
#elif B
^^^^^ @keyword.directive
      ^ @constant
    3,
    ^ @constant.numeric.integer
#endif
^^^^^^ @keyword.directive
    4,
    ^ @constant.numeric.integer
};
#if 0
^^^ @keyword.directive
    ^ @constant.numeric.integer
#endif
^^^^^^ @keyword.directive
