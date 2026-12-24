#define A 1
        ^ @c
// TODO
   ^^^^ @comment
fn a() {
	b := regex.regex_opt(r'^a+')
                        ^^ @regex
}
