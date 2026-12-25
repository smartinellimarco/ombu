class a : public _STD b, public _STD c<d> {};
^^^^^ @keyword.storage.type
      ^ @type
          ^^^^^^ @keyword.storage.modifier
                 ^^^^ @namespace
                      ^ @type
                         ^^^^^^ @keyword.storage.modifier
                                ^^^^ @namespace
                                     ^ @type
                                       ^ @type
template <class T, class U = _STD allocator<T>> class b;
^^^^^^^^ @keyword.storage.type
          ^^^^^ @keyword.storage.type
                ^ @type.parameter
                   ^^^^^ @keyword.storage.type
                         ^ @type.parameter
                           ^ @operator
                             ^^^^ @attribute
                                  ^^^^^^^^^ @type
                                            ^ @type.parameter
                                                ^^^^^ @keyword.storage.type
                                                      ^ @type
_STD string a = _STD string("a");
^^^^ @attribute
     ^^^^^^ @type
            ^ @variable
              ^ @operator
                ^^^^ @namespace
                     ^^^^^^ @type
                            ^^^ @string
_STD string f(_STD vector<int> a, const _STD string& b, DWORD c);
^^^^ @attribute
     ^^^^^^ @type
            ^ @function
              ^^^^ @attribute
                   ^^^^^^ @type
                          ^^^ @type.builtin
                               ^ @variable.parameter
                                  ^^^^^ @keyword.storage.modifier
                                        ^^^^ @attribute
                                             ^^^^^^ @type
                                                   ^ @operator
                                                     ^ @variable.parameter
                                                        ^^^^^ @type
                                                              ^ @variable.parameter
void f() {
^^^^ @type.builtin
     ^ @function
    _STD get<0>(t) = 1;
    ^^^^ @namespace
         ^^^ @function
             ^ @constant.numeric.integer
                ^ @variable
                   ^ @operator
                     ^ @constant.numeric.integer
    _STD cout << a;
    ^^^^ @namespace
         ^^^^ @variable
              ^^ @operator
                 ^ @variable
    _STD swap(a, b);
    ^^^^ @type
         ^^^^ @function
              ^ @variable
                 ^ @type
    _STD unique_ptr<int> d(_STD move(e));
    ^^^^ @attribute
         ^^^^^^^^^^ @type
                    ^^^ @type.builtin
                         ^ @variable
                           ^^^^ @namespace
                                ^^^^ @type
                                     ^ @variable
    if (_STD u16string_view{a, 2} == b) {}
    ^^ @keyword.control.conditional
        ^^^^ @namespace
             ^^^^^^^^^^^^^^ @type
                            ^ @variable
                               ^ @constant.numeric.integer
                                  ^^ @operator
                                     ^ @variable
    c = (_STD streamoff) d.e() + (_STD g);
    ^ @variable
      ^ @operator
         ^^^^ @namespace
              ^^^^^^^^^ @type
                         ^ @variable
                           ^ @function.method
                               ^ @operator
                                  ^^^^ @namespace
                                       ^ @variable
    return _STD allocator<T>{}.allocate(sizeof(_STD h));
    ^^^^^^ @keyword.control.return
           ^^^^ @namespace
                ^^^^^^^^^ @type
                          ^ @type
                               ^^^^^^^^ @function.method
                                        ^^^^^^ @keyword.operator
                                               ^^^^ @namespace
                                                    ^ @type
}
