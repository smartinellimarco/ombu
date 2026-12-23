local offset = count -1;
^^^^^ @keyword.storage.type
      ^^^^^^ @variable
             ^ @operator
               ^^^^^ @variable
                     ^ @operator
                      ^ @constant.numeric.integer
class Weapons.Gun extends ::Items.Weapon </ kind = "gun" /> {
^^^^^ @keyword.storage.type
      ^^^^^^^ @type
              ^^^ @type
                  ^^^^^^^ @keyword
                            ^^^^^ @type
                                  ^^^^^^ @type
                                         ^ @punctuation.bracket
                                          ^ @punctuation.bracket
                                            ^^^^ @attribute
                                                   ^^^^^ @string
                                                          ^ @punctuation.bracket
	static function build() { return Gun() }
 ^^^^^^ @keyword.storage.modifier
        ^^^^^^^^ @keyword.function
                 ^^^^^ @function.method
                           ^^^^^^ @keyword.control.return
                                  ^^^ @constructor
	constructor(ammo = ::Ammo.None) : (offset) { this.ammo = ammo }
 ^^^^^^^^^^^ @constructor
             ^^^^ @variable.parameter
                      ^^^^ @type
                           ^^^^ @variable.other.member
                                              ^^^^ @variable.builtin
                                                   ^^^^ @variable.other.member
}
class ::Tank { }
        ^^^^ @type
::hit <- function(target) : (offset, list) { return target }.bindenv(this)
  ^^^ @variable
      ^^ @operator
                  ^^^^^^ @variable.parameter
                                     ^^^^ @variable
                                                             ^^^^^^^ @function.method
local function count(a) { return a }
               ^^^^^ @function
                     ^ @variable.parameter
local kinds = [class { size = 1 }, class extends Tank { }, { ["key"] = 1 } 2.5e3];
      ^^^^^ @variable
                       ^^^^ @variable.other.member
                                                              ^^^^^ @string
                                                                           ^^^^^ @constant.numeric.float
table = { "json": "\x1F" }
^^^^^ @variable
          ^^^^^^ @string
                  ^ @string
                   ^^^^ @constant.character.escape
total += (count * 2);
^^^^^ @variable
      ^^ @operator
                ^ @operator
                  ^ @constant.numeric.integer
++total;
^^ @operator
