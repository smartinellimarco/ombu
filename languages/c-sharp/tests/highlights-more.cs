[assembly: A("b")]
 ^^^^^^^^ @keyword
           ^ @attribute
             ^^^ @string
[module: B]
 ^^^^^^ @keyword
         ^ @attribute
class C<T>
^^^^^ @keyword.storage.type
      ^ @type
        ^ @type.parameter
    where T : unmanaged
    ^^^^^ @keyword
          ^ @type.parameter
              ^^^^^^^^^ @keyword
{
    public ref readonly int D => ref e;
    ^^^^^^ @keyword.storage.modifier
           ^^^ @keyword.storage.modifier
               ^^^^^^^^ @keyword.storage.modifier
                        ^^^ @type.builtin
                            ^ @variable.other.member
                              ^^ @operator
                                 ^^^ @keyword.storage.modifier
                                     ^ @variable

    void F() => g(ref h, (ref i) => i);
    ^^^^ @type.builtin
         ^ @function.method
             ^^ @operator
                ^ @function
                  ^^^ @keyword.storage.modifier
                      ^ @variable
                          ^^^ @keyword.storage.modifier
                              ^ @variable.parameter
                                 ^^ @operator
                                    ^ @variable.parameter
}
