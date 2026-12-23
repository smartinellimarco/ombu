// Package main is a test.
package main
^ @keyword.control.import
        ^^^^ @namespace

import "fmt"
^ @keyword.control.import
       ^^^^^ @string

const Limit = 10
^ @keyword.storage.modifier
      ^^^^^ @constant
            ^ @operator
              ^^ @constant.numeric.integer

type Point struct {
^ @keyword.storage.type
     ^^^^^ @type
           ^^^^^^ @keyword.storage.type
	X, Y float64
 ^ @variable.other.member
      ^^^^^^^ @type.builtin
}

func (p *Point) Add(q Point) error {
^ @keyword.function
      ^ @variable.parameter
        ^ @operator
                ^^^ @function.method.public
                             ^^^^^ @type.builtin
	for i := 0; i < Limit; i++ {
 ^ @keyword.control.repeat
     ^ @variable
       ^^ @operator
		if q.X == 0.5 && p != nil {
  ^^ @keyword.control.conditional
       ^ @variable.other.member
            ^^^ @constant.numeric.float
                ^^ @operator
                        ^^^ @constant.builtin
			fmt.Println("x\n", len("a"), 'c', true)
       ^^^^^^^ @function.method
                 ^^ @constant.character.escape
                      ^^^ @function.builtin
                                ^^^ @constant.character
                                     ^^^^ @constant.builtin.boolean
		}
	}
	go run()
 ^ @keyword.control
    ^^^ @function
	return nil
 ^ @keyword.control.return
}
