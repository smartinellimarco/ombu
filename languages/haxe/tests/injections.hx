// TODO
^^^^^^^ @comment
/** @param a */
^^^^^^^^^^^^^^^ @jsdoc
var a = ~/b+/g;
^^^^^^^^^^ @haxe
          ^^ @regex
            ^^^ @haxe
#if js
^^^^^^ @haxe
#else
^^^^^ @haxe
var c = 1;
^^^^^^^^^^ @haxe
#end
^^^^ @haxe
