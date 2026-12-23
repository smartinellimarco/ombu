/* a */
^^^^^^^ @comment.around
^^^^^^^ @comment.inside
enum B
^ @class.around +4
^ @definition.enum +4
     ^ @name
{
^ @class.inside +3
^ @fold +3
	C,
 ^ @definition.constant
 ^ @entry.around
 ^ @entry.inside
 ^ @name
	D = 1
 ^ @name
 ^^^^^ @definition.constant
 ^^^^^ @entry.around
 ^^^^^ @entry.inside
}

class E<Class F>
^ @class.around +8
^ @definition.class +8
      ^ @name
        ^^^^^^^ @parameter.around
        ^^^^^^^ @parameter.inside
{
^ @class.inside +7
^ @fold +7
	ref G h;
 ^^^^^^^^ @definition.field
       ^ @name

	void I(int j, float k)
 ^ @definition.method +3
 ^ @function.around +3
      ^ @name
        ^^^^^ @parameter.inside
        ^^^^^^ @parameter.around
               ^^^^^^^ @parameter.around
               ^^^^^^^ @parameter.inside
	{
 ^ @fold +2
 ^ @function.inside +2
		L(j, k);
    ^ @parameter.inside
    ^^ @parameter.around
       ^ @parameter.around
       ^ @parameter.inside
	}
}

typedef map<int, string> M;
^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.type
            ^^^ @parameter.inside
            ^^^^ @parameter.around
                 ^^^^^^ @parameter.around
                 ^^^^^^ @parameter.inside
                         ^ @name
// n
^ @comment.around +1
^ @fold +1
^^^^ @comment.inside
// o
^^^^ @comment.inside
void P() {}
^^^^^^^^^^^ @definition.function
^^^^^^^^^^^ @function.around
     ^ @name
         ^^ @function.inside
