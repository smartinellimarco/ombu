// a
^^^^ @comment.around
^^^^ @comment.inside
class A {
^ @class.around +8
^ @definition.class +8
^ @fold +8
      ^ @name
	b = 1;
 ^ @name
 ^ @class.inside +6
 ^^^^^^ @definition.field
	constructor(c, d) {
 ^ @definition.constructor +2
 ^ @function.around +2
 ^^^^^^^^^^^ @name
             ^ @parameter.inside
             ^^ @parameter.around
                ^ @parameter.around
                ^ @parameter.inside
                   ^ @fold +2
                   ^ @function.inside +2
		c = d;
	}
	function e() {
 ^ @definition.method +2
 ^ @function.around +2
          ^ @name
              ^ @fold +2
              ^ @function.inside +2
		f([1, 2], 3);
    ^^^^^^ @parameter.inside
    ^^^^^^^ @parameter.around
     ^ @entry.inside
     ^^ @entry.around
        ^ @entry.around
        ^ @entry.inside
            ^ @parameter.around
            ^ @parameter.inside
	}
}
enum G { H }
^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^ @definition.enum
     ^ @name
const I = 1;
^^^^^^^^^^^^ @definition.constant
      ^ @name
function j(k) {
^ @definition.function +5
^ @function.around +5
         ^ @name
           ^ @parameter.around
           ^ @parameter.inside
              ^ @fold +5
              ^ @function.inside +5
	return {
        ^ @fold +3
		l = 1,
  ^^^^^^ @entry.around
      ^ @entry.inside
		m = @(n) n + 1
  ^^^^^^^^^^^^^^ @entry.around
      ^^^^^^^^^^ @entry.inside
      ^^^^^^^^^^ @function.around
        ^ @parameter.around
        ^ @parameter.inside
           ^^^^^ @function.inside
	};
}
j.o = function() { return 1; };
      ^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
                 ^^^^^^^^^^^^^ @function.inside
