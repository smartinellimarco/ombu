package main

//go:generate mockgen -source=a.go
              ^^^^^^^ @bash

// TODO: this
   ^^^^ @comment
func f() {
	regexp.MustCompile(`a+`)
                      ^ @regex
	fmt.Fprintf(w, "%5d x", 1)
                 ^^^ @go_format_string
	log.Printf("%v", x)
             ^^ @go_format_string
}
