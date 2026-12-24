enum EDoor
^^^^ @keyword.storage.type
     ^^^^^ @type
{
	OPEN = 1
 ^^^^ @type.enum.variant
      ^ @operator
        ^ @constant.numeric.integer
	CLOSED,
 ^^^^^^ @type.enum.variant
};

#ifdef HOUSES
^^^^^^^ @keyword.directive
       ^^^^^^ @constant
class Door : House
^^^^^ @keyword.storage.type
      ^^^^ @type
             ^^^^^ @type
#else
^^^^^ @keyword.directive
class Door : Thing
^^^^^ @keyword.storage.type
      ^^^^ @variable
             ^^^^^ @variable
#endif
^^^^^^ @keyword.directive
{
	protected int m_A //! how many
 ^^^^^^^^^ @keyword.storage.modifier
           ^^^ @type.builtin
               ^^^ @variable.other.member
                   ^^^^^^^^^^^^ @comment.line.documentation
	string m_B;;
 ^^^^^^ @type.builtin
        ^^^ @variable.other.member

#ifndef OLD
^^^^^^^^ @keyword.directive
        ^^^ @constant
	override void Open()
 ^^^^^^^^ @keyword.storage.modifier
          ^^^^ @type.builtin
               ^^^^ @function.method
	{
		super.Open();
  ^^^^^ @variable.builtin
        ^^^^ @function.method
#else
^^^^^ @keyword.directive
	override void OpenOld(local int a)
 ^^^^^^^^ @keyword.storage.modifier
          ^^^^ @type.builtin
               ^^^^^^^ @function
                       ^^^^^ @keyword.storage.modifier
                             ^^^ @type.builtin
                                 ^ @variable.parameter
	{
		super.OpenOld();
  ^^^^^ @variable.builtin
        ^^^^^^^ @function.method
#endif
^^^^^^ @keyword.directive
		int b
  ^^^ @type.builtin
      ^ @variable
		b = m_A
  ^ @variable
    ^ @operator
      ^^^ @variable.other.member
			+ 1
   ^ @operator
     ^ @constant.numeric.integer
		if (b)
  ^^ @keyword.control.conditional
      ^ @variable
			return
   ^^^^^^ @keyword.control.return

		#ifdef SERVER
  ^^^^^^^ @keyword.directive
         ^^^^^^ @constant
		Print(m_B)
  ^^^^^ @function
        ^^^ @variable.other.member
		#else
  ^^^^^ @keyword.directive
		Print("client")
  ^^^^^ @function
        ^^^^^^^^ @string
		#endif
  ^^^^^^ @keyword.directive
	}
};
