// the guns of a player
^^ @comment.line
   ^^^ @comment.line
       ^^^^ @comment.line
            ^^ @comment.line
               ^ @comment.line
                 ^^^^^^ @comment.line
# old style
^ @comment.line
  ^^^ @comment.line
      ^^^^^ @comment.line
/** Counts the shots. */
^^^ @comment.block.documentation
    ^^^^^^ @comment.block.documentation
           ^^^ @comment.block.documentation
               ^^^^^^ @comment.block.documentation
                      ^^ @comment.block.documentation
const MAX_AMMO = 30;
^^^^^ @keyword.storage.type
      ^^^^^^^^ @constant
               ^ @operator
                 ^^ @constant.numeric.integer
const greeting = "hi\t\"you\"";
      ^^^^^^^^ @constant
                 ^^^ @string
                    ^^^^ @constant.character.escape
                        ^^^ @string
                           ^^ @constant.character.escape
                             ^ @string
enum State { Idle, Walking = 2, dead }
^^^^ @keyword.storage.type
     ^^^^^ @type
             ^^^^ @type.enum.variant
                   ^^^^^^^ @type.enum.variant
                             ^ @constant.numeric.integer
                                ^^^^ @type.enum.variant
local count = 0, other <- null, list = [1, 0x1F, 2.5, -3];
^^^^^ @keyword.storage.type
      ^^^^^ @variable
              ^ @constant.numeric.integer
                 ^^^^^ @variable
                       ^^ @operator
                          ^^^^ @constant.builtin
                                ^^^^ @variable
                                        ^ @constant.numeric.integer
                                           ^^^^ @constant.numeric.integer
                                                 ^^^ @constant.numeric.float
                                                      ^ @operator
                                                       ^ @constant.numeric.integer
var legacy = true;
^^^ @keyword.storage.type
    ^^^^^^ @variable
             ^^^^ @constant.builtin.boolean

class Weapons.Gun extends Weapon </ kind = "rifle", weight = 3 /> {
^^^^^ @keyword.storage.type
      ^^^^^^^ @type
              ^^^ @type
                  ^^^^^^^ @keyword
                          ^^^^^^ @type
                                 ^ @punctuation.bracket
                                  ^ @punctuation.bracket
                                    ^^^^ @attribute
                                           ^^^^^^^ @string
                                                    ^^^^^^ @attribute
                                                                ^ @punctuation.bracket
	static Limit = 10;
 ^^^^^^ @keyword.storage.modifier
        ^^^^^ @variable.other.member
                ^^ @constant.numeric.integer
	</ hidden = true />
    ^^^^^^ @attribute
	ammo = null;
 ^^^^ @variable.other.member
	spare = legacy;
 ^^^^^ @variable.other.member
	["odd key"] = 'a';
  ^^^^ @string
       ^^^^ @string
               ^^^ @constant.character
	constructor(ammo, owner = null, ...) {
 ^^^^^^^^^^^ @constructor
             ^^^^ @variable.parameter
                   ^^^^^ @variable.parameter
                                 ^^^ @operator
		base.constructor(ammo);
  ^^^^ @variable.builtin
       ^^^^^^^^^^^ @function.method
		this.ammo = ammo;
  ^^^^ @variable.builtin
	}
	function fire(times) {
 ^^^^^^^^ @keyword.function
          ^^^^ @function.method
               ^^^^^ @variable.parameter
		foreach (i, shot in this.shots) {
  ^^^^^^^ @keyword.control.repeat
           ^ @variable
              ^^^^ @variable
                   ^^ @keyword.control.repeat
                           ^^^^^ @variable.other.member
			if (shot instanceof Shot && i in list) continue;
   ^^ @keyword.control.conditional
            ^^^^^^^^^^ @keyword.operator
                       ^^^^ @type
                            ^^ @operator
                                 ^^ @keyword.operator
                                          ^^^^^^^^ @keyword.control.repeat
			else if (!shot) break;
   ^^^^ @keyword.control.conditional
            ^ @operator
                   ^^^^^ @keyword.control.repeat
		}
		for (local i = 0; i < times; i++) { ammo -= 1; }
  ^^^ @keyword.control.repeat
                      ^ @operator
                                ^^ @operator
                                      ^^^^ @variable
                                           ^^ @operator
		do { times--; } while (times >= 0);
  ^^ @keyword.control.repeat
            ^^ @operator
                  ^^^^^ @keyword.control.repeat
                               ^^ @operator
		while (times != 3) times += 2;
               ^^ @operator
                           ^^ @operator
		return vargv.len() * 2 % 3 / 1;
  ^^^^^^ @keyword.control.return
         ^^^^^ @variable.builtin
               ^^^ @function.method
                     ^ @operator
                         ^ @operator
                             ^ @operator
	}
}

function Gun::reload(amount) {
              ^^^^^^ @function.method
                     ^^^^^^ @variable.parameter
	switch (state) {
 ^^^^^^ @keyword.control.conditional
         ^^^^^ @variable
		case State.Idle:
  ^^^^ @keyword.control.conditional
             ^^^^ @variable.other.member
			ammo <- amount;
			break;
		default:
  ^^^^^^^ @keyword.control.conditional
			throw "empty";
   ^^^^^ @keyword.control.exception
         ^^^^^^^ @string
	}
	try {
 ^^^ @keyword.control.exception
		::play(amount);
    ^^^^ @function
		rawcall(fire, this);
  ^^^^^^^ @function.builtin
          ^^^^ @variable
	} catch (problem) {
   ^^^^^ @keyword.control.exception
          ^^^^^^^ @variable
		print(problem);
  ^^^^^ @function.builtin
	}
	yield amount;
 ^^^^^ @keyword.control.return
}

local gun = Gun(MAX_AMMO);
      ^^^ @variable
            ^^^ @constructor
local copy = clone gun;
      ^^^^ @variable
             ^^^^^ @keyword.operator
local settings = {
      ^^^^^^^^ @variable
	name = "a",
 ^^^^ @variable.other.member
        ^^^ @string
	"size": 3,
 ^^^^^^ @string
	[count] = @(x, y) x + y,
  ^^^^^ @variable.other.member
           ^ @operator
             ^ @variable.parameter
                ^ @variable.parameter
                     ^ @operator
	function open(door) { return door | 1 & 2 ^ ~3 << 1 >> 2 >>> 3; }
          ^^^^ @function.method
               ^^^^ @variable.parameter
                                   ^ @operator
                                       ^ @operator
                                           ^ @operator
                                             ^ @operator
                                                ^^ @operator
                                                     ^^ @operator
                                                          ^^^ @operator
};
delete settings.name;
^^^^^^ @keyword.operator
gun.onHit = function(target) { target.hurt(target); };
    ^^^^^ @variable.other.member
                     ^^^^^^ @variable.parameter
                                      ^^^^ @function.method
local better = typeof gun == "instance" ? count : 1 <=> 2;
      ^^^^^^ @variable
               ^^^^^^ @keyword.operator
                          ^^ @operator
                             ^^^^^^^^^^ @string
                                        ^ @operator
                                                ^ @operator
                                                    ^^^ @operator
local page = @"C:\maps";
      ^^^^ @variable
             ^^^^^^^^^^ @string
local thread = ::newthread(work);
      ^^^^^^ @variable
                 ^^^^^^^^^ @function.builtin
                           ^^^^ @variable
resume thread;
^^^^^^ @keyword.control
regexp("[a-z]+").search(page);
^^^^^^ @function
         ^ @constant.character
           ^ @constant.character
                 ^^^^^^ @function.method
