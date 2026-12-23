package main
        ^^^^ @namespace

import (
	f "fmt"
 ^ @namespace
	_ "os"
 ^ @comment.unused
)

type Pair[K comparable, V any] struct {
^^^^ @keyword.storage.type
     ^^^^ @type
          ^ @type.parameter
                               ^^^^^^ @keyword.storage.type
	Key K
 ^^^ @variable.other.member
     ^ @type.parameter
	Value V
       ^ @type.parameter
}

const (Max = 10; min = iota)
       ^^^ @constant
                 ^^^ @constant
                       ^^^^ @constant.builtin

// Doc of Map.
func Map[T, U any](items []T, f func(T) U, rest ...int) []U {
^^^^ @keyword.function
     ^^^ @function.public
                   ^^^^^ @variable.parameter
                           ^ @type.parameter
                                        ^ @type.parameter
                                           ^^^^ @variable.parameter
                                                   ^^^ @type.builtin
	out := make([]U, 0, len(items))
        ^^^^ @function.builtin
                     ^^^ @function.builtin
                         ^^^^^ @variable.parameter
	for _, item := range items {
 ^^^ @keyword.control.repeat
     ^ @comment.unused
                ^^^^^ @keyword.control.repeat
		if item == nil { continue }
     ^^^^ @variable
             ^^^ @constant.builtin
                   ^^^^^^^^ @keyword.control.repeat
		out = append(out, f(item))
        ^^^^^^ @function.builtin
                      ^^^^ @variable
	}
	switch v := x.(type) {
 ^^^^^^ @keyword.control.conditional
                ^^^^ @keyword.storage.type
	case int: fallthrough
           ^^^^^^^^^^^ @keyword.control
	default: break
 ^^^^^^^ @keyword.control.conditional
          ^^^^^ @keyword.control.repeat
	}
	return out
}

func (p *Pair[K, V]) Swap() error {
      ^ @variable.parameter
                     ^^^^ @function.method.public
                            ^^^^^ @type.builtin
	p.Key, z = p.Get(true), 'a'
 ^ @variable.parameter
   ^^^ @variable.other.member
              ^^^ @function.method
                  ^^^^ @constant.builtin.boolean
	fmt.Println("a\n", Max, 1.5, 3i)
 ^^^ @variable
     ^^^^^^^ @function.method
               ^^ @constant.character.escape
                    ^^^ @constant
                              ^^ @constant.numeric.float
	return Pair[string, int]{Key: "a"}
                          ^^^ @variable.other.member
outer:
	goto outer
 ^^^^ @keyword.control
      ^^^^^ @label
}
