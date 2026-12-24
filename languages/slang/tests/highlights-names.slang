import foo;
^^^^^^ @keyword.control.import
       ^^^ @namespace
interface IFoo { associatedtype T; float f(int a); }
^^^^^^^^^ @keyword.storage.type
          ^^^^ @type
                 ^^^^^^^^^^^^^^ @keyword.storage.type
                                ^ @type
                                   ^^^^^ @type.builtin
                                         ^ @function.method
                                           ^^^ @type.builtin
                                               ^ @variable.parameter
struct S : IFoo { float4 pos : SV_Position; __init() { this.pos = 0; } property int x { get { return 1; } } }
^^^^^^ @keyword.storage.type
       ^ @type
           ^^^^ @type
                  ^^^^^^ @type.builtin
                         ^^^ @variable.other.member
                               ^^^^^^^^^^^ @attribute
                                            ^^^^^^ @keyword.function
                                                       ^^^^ @variable.builtin
                                                            ^^^ @variable.other.member
                                                                ^ @operator
                                                                  ^ @constant.numeric.integer
                                                                       ^^^^^^^^ @keyword.storage.type
                                                                                ^^^ @type.builtin
                                                                                    ^ @variable.other.member
                                                                                        ^^^ @keyword.function
                                                                                              ^^^^^^ @keyword.control.return
                                                                                                     ^ @constant.numeric.integer
[numthreads(1, 1, 1)]
 ^^^^^^^^^^ @attribute
            ^ @constant.numeric.integer
               ^ @constant.numeric.integer
                  ^ @constant.numeric.integer
float4 main<T : IFoo>(in uint id : SV_VertexID, uniform T t) {
^^^^^^ @type.builtin
       ^^^^ @function
            ^ @type.parameter
                ^^^^ @type
                      ^^ @keyword.storage.modifier
                         ^^^^ @type.builtin
                              ^^ @variable.parameter
                                   ^^^^^^^^^^^ @attribute
                                                ^^^^^^^ @keyword.storage.modifier
                                                        ^ @type.parameter
                                                          ^ @variable.parameter
  let a = 1.0f; var b : int = 2;
  ^^^ @keyword.storage.type
      ^ @variable
        ^ @operator
          ^^^^ @constant.numeric.float
                ^^^ @keyword.storage.type
                    ^ @variable
                        ^^^ @type.builtin
                            ^ @operator
                              ^ @constant.numeric.integer
  RWTexture2D<float4> tex;
  ^^^^^^^^^^^ @type.builtin
              ^^^^^^ @type.builtin
                      ^^^ @variable
  if (a is T) { discard; }
  ^^ @keyword.control.conditional
      ^ @variable
        ^^ @keyword.operator
           ^ @type.parameter
                ^^^^^^^ @keyword.control.return
  return float4(saturate(a), 0, 0, 1).xyzw;
  ^^^^^^ @keyword.control.return
         ^^^^^^ @type.builtin
                ^^^^^^^^ @function.builtin
                         ^ @variable
                             ^ @constant.numeric.integer
                                ^ @constant.numeric.integer
                                   ^ @constant.numeric.integer
                                      ^^^^ @variable.other.member
}
