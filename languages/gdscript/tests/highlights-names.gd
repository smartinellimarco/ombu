@tool
^ @attribute
 ^^^^ @attribute
class_name Foo extends Node2D
^^^^^^^^^^ @keyword.storage.type
           ^^^ @type
               ^^^^^^^ @keyword.storage.modifier
                       ^^^^^^ @type.builtin
## doc
^^^^^^ @comment.line.documentation
signal hit(x: int)
^^^^^^ @keyword.storage.type
       ^^^ @variable.other.member
           ^ @variable.parameter
            ^ @punctuation.delimiter
              ^^^ @type.builtin
enum Kind { A, B = 2 }
^^^^ @keyword.storage.type
     ^^^^ @type
            ^ @type.enum.variant
                 ^ @operator
                   ^ @constant.numeric.integer
const MAX := 3
^^^^^ @keyword.storage.modifier
      ^^^ @constant
          ^^ @operator
@export var speed: float = 2.5
        ^^^ @keyword.storage.type
            ^^^^^ @variable.other.member
                   ^^^^^ @type.builtin
                           ^^^ @constant.numeric.float
var n = $Path/To as Node
        ^^^^^^^^ @string.special.path
                 ^^ @keyword.operator
                    ^^^^ @type.builtin
func _ready() -> void:
^^^^ @keyword.function
     ^^^^^^ @function
              ^^ @operator
                 ^^^^ @type.builtin
	if a > 1 and not b:
 ^^ @keyword.control.conditional
      ^ @operator
          ^^^ @keyword.operator
              ^^^ @keyword.operator
		pass
  ^^^^ @keyword
	elif c in d:
 ^^^^ @keyword.control.conditional
        ^^ @keyword.operator
		print("a\n", self.name)
  ^^^^^ @function.builtin
          ^^ @constant.character.escape
               ^^^^ @variable.builtin
                    ^^^^ @variable.other.member
	else:
 ^^^^ @keyword.control.conditional
		return
  ^^^^^^ @keyword.control.return
	for i in range(10):
 ^^^ @keyword.control.repeat
     ^ @variable
       ^^ @keyword.control.repeat
          ^^^^^ @function.builtin
		continue
  ^^^^^^^^ @keyword.control.repeat
	match x:
 ^^^^^ @keyword.control.conditional
		_:
  ^ @variable.builtin
			foo.bar(1)
       ^^^ @function.method
	var f = Foo.new()
         ^^^ @type
             ^^^ @constructor
	await f
 ^^^^^ @keyword
	var e = {"a": true, b = &"c"}
          ^^^ @string
               ^^^^ @constant.builtin.boolean
                         ^^^^ @string.special.symbol
	Vector2.ZERO
         ^^^^ @constant
	preload("a")
 ^^^^^^^ @keyword.control.import
class Inner:
^^^^^ @keyword.storage.type
      ^^^^^ @type
	func _init(z = 1): super(z)
      ^^^^^ @constructor
                    ^^^^^ @variable.builtin
                          ^ @variable.parameter
	static func w(): x[0] += PI
 ^^^^^^ @keyword.storage.modifier
             ^ @function
                       ^^ @operator
                          ^^ @constant.builtin
# note
^^^^^^ @comment.line
