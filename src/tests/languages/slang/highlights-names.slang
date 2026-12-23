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
                                               ^ @variable.parameter
struct S : IFoo { float4 pos : SV_Position; __init() { this.pos = 0; } property int x { get { return 1; } } }
^^^^^^ @keyword.storage.type
       ^ @type
                  ^^^^^^ @type.builtin
                         ^^^ @variable.other.member
                               ^^^^^^^^^^^ @variable.builtin
                                            ^^^^^^ @constructor
                                                       ^^^^ @variable.builtin
                                                                       ^^^^^^^^ @keyword.storage.type
                                                                                    ^ @variable.other.member
                                                                                        ^^^ @keyword.function
[numthreads(1, 1, 1)]
^ @attribute
 ^^^^^^^^^^ @attribute
                    ^ @attribute
float4 main<T : IFoo>(in uint id : SV_VertexID, uniform T t) {
       ^^^^ @function
            ^ @type
                ^^^^ @type
                      ^^ @keyword.storage.modifier
                                   ^^^^^^^^^^^ @variable.builtin
                                                ^^^^^^^ @keyword.storage.modifier
  let a = 1.0f; var b : int = 2;
  ^^^ @keyword.storage.type
      ^ @variable
          ^^^^ @constant.numeric.float
                ^^^ @keyword.storage.type
  RWTexture2D<float4> tex;
  ^^^^^^^^^^^ @type
  if (a is T) { discard; }
  ^^ @keyword.control.conditional
        ^^ @keyword.operator
           ^ @type
                ^^^^^^^ @keyword.control.return
  return float4(saturate(a), 0, 0, 1).xyzw;
         ^^^^^^ @type.builtin
                ^^^^^^^^ @function.builtin
                                      ^^^^ @variable.other.member
}
