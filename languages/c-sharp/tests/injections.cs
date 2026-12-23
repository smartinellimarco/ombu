var a = new Regex(@"^a");
                    ^ @regex
var b = Regex.IsMatch(c, "^a");
                          ^ @regex
// TODO
   ^^^^ @comment
#if A
class B { }
#else
class C { }
^^^^^ @c_sharp
#endif
