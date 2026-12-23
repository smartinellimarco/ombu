package main

import (
^ @fold +2
	"fmt"
)

// one
^ @comment.around +1
^ @fold +1
^^^^^^ @comment.inside
// two
^^^^^^ @comment.inside
type Point struct {
^ @class.around +3
^ @fold +3
     ^ @definition.type +3
     ^^^^^ @name
                  ^ @class.inside +3
	X int
	Y int
}

type Shape interface {
^ @class.around +2
^ @fold +2
     ^ @definition.type +2
     ^^^^^ @name
	Area() float64
 ^^^^^^^^^^^^^^ @class.inside
}

const Max = 1
      ^^^ @name
      ^^^^^^^ @definition.constant

func (p Point) Add(q, r Point) Point {
^ @definition.method +6
^ @fold +6
^ @function.around +6
      ^^^^^^^ @parameter.around
      ^^^^^^^ @parameter.inside
               ^^^ @name
                   ^^^^^^^^^^ @parameter.around
                   ^^^^^^^^^^ @parameter.inside
                                     ^ @fold +6
                                     ^ @function.inside +6
	points := []Point{{X: 1}, q}
                   ^^^^^^ @entry.inside
                   ^^^^^^^ @entry.around
                           ^ @entry.around
                           ^ @entry.inside
	go func() {
    ^ @fold +2
    ^ @function.around +2
           ^ @fold +2
           ^ @function.inside +2
		fmt.Println(p, q)
              ^ @parameter.inside
              ^^ @parameter.around
                 ^ @parameter.around
                 ^ @parameter.inside
	}()
	return p
}

func TestAdd(t *testing.T) {
^ @definition.function +4
^ @fold +4
^ @function.around +4
^ @test.around +4
     ^^^^^^^ @name
             ^^^^^^^^^^^^ @parameter.around
             ^^^^^^^^^^^^ @parameter.inside
                           ^ @fold +4
                           ^ @function.inside +4
                           ^ @test.inside +4
	if true {
 ^ @fold +2
         ^ @fold +2
		t.Fail()
	}
}
