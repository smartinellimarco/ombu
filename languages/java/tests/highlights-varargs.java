class A {
^^^^^ @keyword.storage.type
      ^ @type
  void f(@B Object @C ... d) {}
  ^^^^ @type.builtin
       ^ @function.method
         ^^ @attribute
            ^^^^^^ @type
                   ^^ @attribute
                      ^^^ @operator
                          ^ @variable.parameter
}
