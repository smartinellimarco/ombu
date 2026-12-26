module foo <char SIZE, Type>;
^^^^^^ @keyword.storage.type
       ^^^ @namespace
           ^ @operator
            ^^^^ @type.builtin
                 ^^^^ @type.parameter
                       ^^^^ @type.parameter
                           ^ @operator
struct Baz <.Foo> @private { Type b; }
^^^^^^ @keyword.storage.type
       ^^^ @type
           ^ @operator
             ^^^ @type.parameter
                ^ @operator
                  ^^^^^^^^ @attribute
                             ^^^^ @type
                                  ^ @variable.other.member
const int BAR <.Foo> = 1;
^^^^^ @keyword.storage.modifier
      ^^^ @type.builtin
          ^^^ @constant
              ^ @operator
                ^^^ @type.parameter
                   ^ @operator
                     ^ @operator
                       ^ @constant.numeric.integer
fn void a() <._g> @init {
^^ @keyword.function
   ^^^^ @type.builtin
        ^ @function
            ^ @operator
              ^^ @type.parameter
                ^ @operator
                  ^^^^^ @attribute
	$switch 1:
 ^^^^^^^ @keyword.directive
         ^ @constant.numeric.integer
		$case (Baz)1..(Baz)5: return;
  ^^^^^ @keyword.directive
         ^^^ @type
             ^ @constant.numeric.integer
              ^^ @operator
                 ^^^ @type
                     ^ @constant.numeric.integer
                        ^^^^^^ @keyword.control.return
	$endswitch
 ^^^^^^^^^^ @keyword.directive
}
attrmacro @Bar(x) <.Foo> = @align(x);
^^^^^^^^^ @keyword.storage.type
          ^^^^ @attribute
               ^ @variable.parameter
                  ^ @operator
                    ^^^ @type.parameter
                       ^ @operator
                         ^ @operator
                           ^^^^^^ @attribute
                                  ^ @variable.parameter
