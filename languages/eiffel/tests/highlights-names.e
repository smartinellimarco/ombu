note
	description: "doc"
 ^^^^^^^^^^^ @label
            ^ @punctuation.delimiter
              ^^^^^ @string
deferred class FOO [G -> BAR create make end]
^^^^^^^^ @keyword.storage.modifier
         ^^^^^ @keyword.storage.type
               ^^^ @type
                    ^ @type.parameter
                      ^^ @operator
                             ^^^^^^ @keyword
                                    ^^^^ @function.method
inherit
	BAZ
		rename a as b
  ^^^^^^ @keyword
         ^ @function.method
           ^^ @keyword
              ^ @function.method
		end
feature {NONE} -- Init
^^^^^^^ @keyword.function
         ^^^^ @type.builtin
               ^^^^^^^ @comment.line.documentation
	make (x, y: INTEGER; z: detachable STRING)
 ^^^^ @function.method
       ^ @variable.parameter
             ^^^^^^^ @type.builtin
                         ^^^^^^^^^^ @keyword.storage.modifier
                                    ^^^^^^ @type.builtin
		require
  ^^^^^^^ @keyword.control.exception
			pos: x > 0
   ^^^ @label
          ^ @operator
            ^ @constant.numeric.integer
		local
  ^^^^^ @keyword.storage.type
			i: REAL_64
   ^ @variable
		do
  ^^ @keyword.function
			if x = 1 and then y /= 2 then
   ^^ @keyword.control.conditional
        ^ @operator
            ^^^^^^^^ @keyword.operator
                            ^^^^ @keyword.control.conditional
				print ("a%Nb") -- note
    ^^^^^ @function
             ^^ @constant.character.escape
                   ^^^^^^^ @comment.line
			elseif not z.is_empty then
          ^^^ @keyword.operator
                ^^^^^^^^ @variable.other.member
				Result := Current.foo (1.5, 'c')
    ^^^^^^ @variable.builtin
           ^^ @operator
              ^^^^^^^ @variable.builtin
                      ^^^ @function.method
                           ^ @constant.numeric.float
                                ^^^ @constant.character
			else
				create w.make (3)
             ^^^^ @function.method
			end
   ^^^ @keyword.control.conditional
			from i := 1 until i > 3 loop i := i + 1 end
   ^^^^ @keyword.control.repeat
               ^^^^^ @keyword.control.repeat
                           ^^^^ @keyword.control.repeat
                                       ^ @operator
                                           ^^^ @keyword.control.repeat
			inspect x
   ^^^^^^^ @keyword.control.conditional
			when 1 then a := Void
   ^^^^ @keyword.control.conditional
                    ^^^^ @constant.builtin
			end
			Precursor (x)
   ^^^^^^^^^ @function.builtin
		ensure
  ^^^^^^ @keyword.control.exception
			done: old x = x
         ^^^ @keyword
		end
  ^^^ @keyword.function
	count: INTEGER = 3
 ^^^^^ @variable.other.member
invariant
	a: True
    ^^^^ @constant.builtin.boolean
end
^^^ @keyword.storage.type
