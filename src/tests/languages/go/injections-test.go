package main

func main() {
	re := regexp.MustCompile(`^a+$`)
                           ^^^^ @regex
 // <- !@regex
	re = regexp.MustCompile("^b+$")
                          ^^^^ @regex
	fmt.Printf("%d items", 3)
             ^^ @go_format_string
//                      ^ !@printf
	fmt.Fprintf(w, "%s", re)
                 ^^ @go_format_string
}
