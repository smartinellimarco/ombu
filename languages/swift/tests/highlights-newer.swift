@_lifetime(borrow self)
^^^^^^^^^^ @attribute
           ^^^^^^ @keyword
                  ^^^^ @variable.builtin
@rethrows protocol A {}
^^^^^^^^^ @attribute
          ^^^^^^^^ @keyword.storage.type
                   ^ @type
@_silgen_name("a") func a(_ b: _const Int) -> C.Type
^^^^^^^^^^^^^ @attribute
              ^^^ @string
                   ^^^^ @keyword.function
                        ^ @function
                          ^ @variable.parameter
                            ^ @variable.parameter
                               ^^^^^^ @keyword.storage.modifier
                                      ^^^ @type.builtin
                                           ^^ @operator
                                              ^ @type
                                                ^^^^ @type
struct B {
^^^^^^ @keyword.storage.type
       ^ @type
  var a: Int { borrowing get { 1 } }
  ^^^ @keyword.storage.type
      ^ @variable.other.member
         ^^^ @type.builtin
               ^^^^^^^^^ @keyword
                         ^^^ @keyword
                               ^ @constant.numeric.integer
  var b: Int { _read { yield c } mutate { &d } }
  ^^^ @keyword.storage.type
      ^ @variable.other.member
         ^^^ @type.builtin
               ^^^^^ @keyword
                       ^^^^^ @keyword.control.return
                             ^ @variable
                                 ^^^^^^ @keyword
                                          ^ @operator
                                           ^ @variable
  #if compiler(>=6.3)
  ^^^^^^^^^^^^ @keyword.directive
               ^^ @operator
                 ^ @constant.numeric.integer
                   ^ @constant.numeric.integer
  @available(Android 24, *)
  ^^^^^^^^^^ @attribute
             ^^^^^^^ @type
                     ^^ @constant.numeric.integer
                         ^ @operator
  #endif
  ^^^^^^ @keyword.directive
  func _$c(_ d: nonisolated(nonsending) () async -> sending A) { _$e() }
  ^^^^ @keyword.function
       ^^^ @function.method
           ^ @variable.parameter
             ^ @variable.parameter
                ^^^^^^^^^^^ @keyword.storage.modifier
                            ^^^^^^^^^^ @keyword.storage.modifier
                                           ^^^^^ @keyword.control
                                                 ^^ @operator
                                                    ^^^^^^^ @keyword.storage.modifier
                                                            ^ @type
                                                                 ^^^ @function
  static func ... (a: B, b: B) {}
  ^^^^^^ @keyword.storage.modifier
         ^^^^ @keyword.function
              ^^^ @operator
                   ^ @variable.parameter
                      ^ @type
                         ^ @variable.parameter
                            ^ @type
}
let c = Swift::max(1, a.b::c)
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
        ^^^^^ @namespace
               ^^^ @function
                   ^ @constant.numeric.integer
                      ^ @variable.other.member
                        ^ @namespace
                           ^ @variable.other.member
let d = (a: any A, b: B).self
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
         ^ @variable.other.member
            ^^^ @keyword
                ^ @type
                   ^ @variable.other.member
                      ^ @type
                         ^^^^ @variable.builtin
let e = a.b(/^[a-z]\/ c$/, action: /A.b)
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
        ^ @variable.other.member
          ^ @function.method
            ^ @string.regexp
             ^ @operator
               ^ @constant.character
                ^ @operator
                 ^ @constant.character
                   ^^ @constant.character.escape
                      ^ @string.regexp
                       ^ @operator
                        ^ @string.regexp
                           ^^^^^^ @variable.parameter
                                   ^ @operator
                                    ^ @type
                                      ^ @variable.other.member
let f = b("/*", "*/")
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
        ^ @function
          ^^^^ @string
                ^^^^ @string
if case .a = b, unsafe !c.d { e() }
^^ @keyword.control.conditional
   ^^^^ @keyword.control.conditional
         ^ @variable.other.member
           ^ @operator
             ^ @variable.other.member
                ^^^^^^ @keyword.operator
                       ^ @operator
                        ^ @variable
                          ^ @variable.other.member
                              ^ @function
switch consume a {
^^^^^^ @keyword.control.conditional
       ^^^^^^^ @keyword.operator
               ^ @variable.other.member
#if os(Linux)
^^^^^^ @keyword.directive
       ^^^^^ @type
case .a..<.b: c()
^^^^ @keyword.control.conditional
      ^ @type.enum.variant
       ^^^^ @operator
           ^ @variable.other.member
              ^ @function
#endif
^^^^^^ @keyword.directive
case (1 + 2)...b, .c(): fallthrough
^^^^ @keyword.control.conditional
      ^ @constant.numeric.integer
        ^ @operator
          ^ @constant.numeric.integer
            ^^^ @operator
               ^ @variable.other.member
                   ^ @variable
                        ^^^^^^^^^^^ @keyword.control.conditional
case (nil, let max?): prefix = lazy + each
^^^^ @keyword.control.conditional
      ^^^ @constant.builtin
           ^^^ @keyword.storage.type
               ^^^ @variable
                  ^ @operator
                      ^^^^^^ @variable
                             ^ @operator
                               ^^^^ @variable
                                    ^ @operator
                                      ^^^^ @variable
}
a { 1 } 
^ @function
    ^ @constant.numeric.integer
b: { 2 }
^ @variable.other.member
     ^ @constant.numeric.integer
#warning("a")
^^^^^^^^ @function.macro
         ^^^ @string
