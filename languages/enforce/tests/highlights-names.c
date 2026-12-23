#include "scripts/config.c"
^^^^^^^^^ @keyword.directive
         ^^^^^^^^^^^^^^^^^^ @string.special.path
#ifdef SERVER // on it
^^^^^^^ @keyword.directive
       ^^^^^^ @constant
              ^^^^^^^^ @comment.line
/** @brief The state */
^^^^ @comment.block.documentation
    ^^^^^^ @keyword
           ^^^^^^^^^^^^ @comment.block.documentation
enum EDoorState : int
^^^^ @keyword.storage.type
     ^^^^^^^^^^ @type
                  ^^^ @type
{
	OPEN = 1,
 ^^^^ @type.enum.variant
      ^ @operator
        ^ @constant.numeric.integer
	[Attribute("2")] CLOSED
  ^^^^^^^^^ @attribute
            ^^^ @string
                  ^^^^^^ @type.enum.variant
}
#endif
^^^^^^ @keyword.directive

typedef array<ref Door> TDoors;
^^^^^^^ @keyword.storage.type
        ^^^^^ @type
              ^^^ @keyword.storage.modifier
                  ^^^^ @type
                        ^^^^^^ @type

modded class Door<Class T> : HouseBase
^^^^^^ @keyword.storage.modifier
       ^^^^^ @keyword.storage.type
             ^^^^ @type
                  ^^^^^ @type
                        ^ @type.parameter
                             ^^^^^^^^^ @type
{
	private ref static map<string, autoptr Door> s_Doors = new map<string, autoptr Door>();
 ^^^^^^^ @keyword.storage.modifier
         ^^^ @keyword.storage.modifier
             ^^^^^^ @keyword.storage.modifier
                    ^^^ @type
                        ^^^^^^ @type.builtin
                                ^^^^^^^ @keyword.storage.modifier
                                        ^^^^ @type
                                              ^^^^^^^ @variable.other.member
                                                      ^ @operator
                                                        ^^^ @keyword.operator
                                                            ^^^ @constructor
                                                                ^^^^^^ @type.builtin
                                                                        ^^^^^^^ @keyword.storage.modifier
                                                                                ^^^^ @type
	protected const int MAX_LOCKS = 0x2;
 ^^^^^^^^^ @keyword.storage.modifier
           ^^^^^ @keyword.storage.modifier
                 ^^^ @type.builtin
                     ^^^^^^^^^ @constant
                               ^ @operator
                                 ^^^ @constant.numeric.integer
	float m_Angle, m_Speed[2]; //! in degrees
 ^^^^^ @type.builtin
       ^^^^^^^ @variable.other.member
                ^^^^^^^ @variable.other.member
                        ^ @constant.numeric.integer
                            ^^^^^^^^^^^^^^ @comment.line.documentation

	void Door(notnull EntityAI parent, out bool done = false)
 ^^^^ @type.builtin
      ^^^^ @constructor
           ^^^^^^^ @keyword.storage.modifier
                   ^^^^^^^^ @type
                            ^^^^^^ @variable.parameter
                                    ^^^ @keyword.storage.modifier
                                        ^^^^ @type.builtin
                                             ^^^^ @variable.parameter
                                                  ^ @operator
                                                    ^^^^^ @constant.builtin.boolean
	{
		m_Angle = 1.5e+2;
  ^^^^^^^ @variable.other.member
          ^ @operator
            ^^^^^^ @constant.numeric.float
		super.Init(parent);
  ^^^^^ @variable.builtin
        ^^^^ @function.method
             ^^^^^^ @variable.parameter
	}

	void ~Door();
 ^^^^ @type.builtin
      ^ @operator
       ^^^^ @constructor

	override bool Open(int angle)
 ^^^^^^^^ @keyword.storage.modifier
          ^^^^ @type.builtin
               ^^^^ @function.method
                    ^^^ @type.builtin
                        ^^^^^ @variable.parameter
	{
		auto next = this.m_Next;
  ^^^^ @type.builtin
       ^^^^ @variable
            ^ @operator
              ^^^^ @variable.builtin
                   ^^^^^^ @variable.other.member
		foreach (string name, Door door : s_Doors)
  ^^^^^^^ @keyword.control.repeat
           ^^^^^^ @type.builtin
                  ^^^^ @variable
                        ^^^^ @type
                             ^^^^ @variable
                                    ^^^^^^^ @variable.other.member
		{
			if (!door || name == "a\n")
   ^^ @keyword.control.conditional
       ^ @operator
        ^^^^ @variable
             ^^ @operator
                ^^^^ @variable
                     ^^ @operator
                        ^^ @string
                          ^^ @constant.character.escape
                            ^ @string
				continue;
    ^^^^^^^^ @keyword.control.repeat
			door.Close(force: true);
   ^^^^ @variable
        ^^^^^ @function.method
              ^^^^^ @variable.parameter
                     ^^^^ @constant.builtin.boolean
		}

		switch (angle)
  ^^^^^^ @keyword.control.conditional
          ^^^^^ @variable.parameter
		{
			case EDoorState.OPEN:
   ^^^^ @keyword.control.conditional
        ^^^^^^^^^^ @type
                   ^^^^ @constant
				Print("open " + angle.ToString());
    ^^^^^ @function
          ^^^^^^^ @string
                  ^ @operator
                    ^^^^^ @variable.parameter
                          ^^^^^^^^ @function.method
				break;
    ^^^^^ @keyword.control.conditional
			default:
   ^^^^^^^ @keyword.control.conditional
				return NULL;
    ^^^^^^ @keyword.control.return
           ^^^^ @constant.builtin
		}

		for (int i = 0; i < 10; i++) { delete GetDoor(i); }
  ^^^ @keyword.control.repeat
       ^^^ @type.builtin
           ^ @variable
             ^ @operator
               ^ @constant.numeric.integer
                  ^ @variable
                    ^ @operator
                      ^^ @constant.numeric.integer
                          ^ @variable
                           ^^ @operator
                                 ^^^^^^ @keyword.operator
                                        ^^^^^^^ @function
                                                ^ @variable
		TIntArray list = {1, -2};
  ^^^^^^^^^ @type
            ^^^^ @variable
                 ^ @operator
                    ^ @constant.numeric.integer
                       ^ @operator
                        ^ @constant.numeric.integer
		list[0] = Math.Max(MAX_LOCKS, (int) next.angle);
  ^^^^ @variable
       ^ @constant.numeric.integer
          ^ @operator
            ^^^^ @type
                 ^^^ @function.method
                     ^^^^^^^^^ @variable.other.member
                                 ^^^ @type.builtin
                                      ^^^^ @variable
                                           ^^^^^ @variable.other.member
		return true;
  ^^^^^^ @keyword.control.return
         ^^^^ @constant.builtin.boolean
	}
}

proto native void Print(void var);
^^^^^ @keyword.storage.modifier
      ^^^^^^ @keyword.storage.modifier
             ^^^^ @type.builtin
                  ^^^^^ @function
                        ^^^^ @type.builtin
                             ^^^ @variable.parameter
