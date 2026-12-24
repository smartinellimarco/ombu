module a.b;
^^^^^^ @keyword.control.import
       ^ @namespace
         ^ @namespace
__include "c";
^^^^^^^^^ @keyword.control.import
          ^^^ @string.special.path
implementing d;
^^^^^^^^^^^^ @keyword.control.import
             ^ @namespace
__exported import e;
^^^^^^^^^^ @keyword.control.import
           ^^^^^^ @keyword.control.import
                  ^ @namespace

public interface IShape<T : IFloat & IBar, let N : int = 4> : IBase, A.B {
^^^^^^ @keyword.storage.modifier
       ^^^^^^^^^ @keyword.storage.type
                 ^^^^^^ @type
                        ^ @type.parameter
                            ^^^^^^ @type
                                   ^ @operator
                                     ^^^^ @type
                                           ^^^ @keyword.storage.type
                                               ^ @constant
                                                   ^^^ @type.builtin
                                                       ^ @operator
                                                         ^ @constant.numeric.integer
                                                              ^^^^^ @type
                                                                     ^ @type
                                                                       ^ @type
    associatedtype Differential : IDifferentiable where Differential == T;
    ^^^^^^^^^^^^^^ @keyword.storage.type
                   ^^^^^^^^^^^^ @type
                                  ^^^^^^^^^^^^^^^ @type
                                                  ^^^^^ @keyword.storage.type
                                                        ^^^^^^^^^^^^ @type
                                                                     ^^ @operator
                                                                        ^ @type.parameter
    [Differentiable] float area(no_diff float3 at);
     ^^^^^^^^^^^^^^ @attribute
                     ^^^^^ @type.builtin
                           ^^^^ @function.method
                                ^^^^^^^ @keyword.storage.modifier
                                        ^^^^^^ @type.builtin
                                               ^^ @variable.parameter
    static const int size;
    ^^^^^^ @keyword.storage.modifier
           ^^^^^ @keyword.storage.modifier
                 ^^^ @type.builtin
                     ^^^^ @variable.other.member
    property float width { get; set; }
    ^^^^^^^^ @keyword.storage.type
             ^^^^^ @type.builtin
                   ^^^^^ @variable.other.member
                           ^^^ @keyword.function
                                ^^^ @keyword.function
    __subscript(int i) -> T { get; ref; }
    ^^^^^^^^^^^ @keyword.function
                ^^^ @type.builtin
                    ^ @variable.parameter
                          ^ @type.parameter
                              ^^^ @keyword.function
                                   ^^^ @keyword.function
    __init(int a);
    ^^^^^^ @keyword.function
           ^^^ @type.builtin
               ^ @variable.parameter
    __constraint T == N;
    ^^^^^^^^^^^^ @keyword.storage.type
                 ^ @type.parameter
                   ^^ @operator
                      ^ @type
}

internal struct Box<T, int N> : IShape<T> where T : IFloat, IBar where nonempty(N) {
^^^^^^^^ @keyword.storage.modifier
         ^^^^^^ @keyword.storage.type
                ^^^ @type
                    ^ @type.parameter
                       ^^^ @type.builtin
                           ^ @constant
                                ^^^^^^ @type
                                       ^ @type
                                          ^^^^^ @keyword.storage.type
                                                ^ @type
                                                    ^^^^^^ @type
                                                            ^^^^ @type
                                                                 ^^^^^ @keyword.storage.type
                                                                       ^^^^^^^^ @function
                                                                                ^ @constant
    typealias Pair = A & B;
    ^^^^^^^^^ @keyword.storage.type
              ^^^^ @type
                   ^ @operator
                     ^ @type
                       ^ @operator
                         ^ @type
    let first : int = 1;
    ^^^ @keyword.storage.type
        ^^^^^ @variable.other.member
                ^^^ @type.builtin
                    ^ @operator
                      ^ @constant.numeric.integer
    var second = 2.0;
    ^^^ @keyword.storage.type
        ^^^^^^ @variable.other.member
               ^ @operator
                 ^^^ @constant.numeric.float
    override float[4] rows;
    ^^^^^^^^ @keyword.storage.modifier
             ^^^^^ @type.builtin
                   ^ @constant.numeric.integer
                      ^^^^ @variable.other.member
    __implicit_conversion(100) __init(int a) { this = {}; }
    ^^^^^^^^^^^^^^^^^^^^^ @keyword.storage.modifier
                          ^^^ @constant.numeric.integer
                               ^^^^^^ @keyword.function
                                      ^^^ @type.builtin
                                          ^ @variable.parameter
                                               ^^^^ @variable.builtin
                                                    ^ @operator
    [mutating] void grow() { this.first = float.maxValue; }
     ^^^^^^^^ @attribute
               ^^^^ @type.builtin
                    ^^^^ @function.method
                             ^^^^ @variable.builtin
                                  ^^^^^ @variable.other.member
                                        ^ @operator
                                          ^^^^^ @type.builtin
                                                ^^^^^^^^ @variable.other.member
}

extension Box<int, 4> : IOther { }
^^^^^^^^^ @keyword.storage.type
          ^^^ @type
              ^^^ @type.builtin
                   ^ @constant.numeric.integer
                        ^^^^^^ @type
extern struct Linked : IShape = Box<int, 4>;
^^^^^^ @keyword.storage.modifier
       ^^^^^^ @keyword.storage.type
              ^^^^^^ @type
                       ^^^^^^ @type
                              ^ @operator
                                ^^^ @type
                                    ^^^ @type.builtin
                                         ^ @constant.numeric.integer
__generic<T : IFloat> T old(T a);
^^^^^^^^^ @keyword.storage.type
          ^ @type.parameter
              ^^^^^^ @type
                      ^ @type.parameter
                        ^^^ @function
                            ^ @type.parameter
                              ^ @variable.parameter

func sum<each T>(all : inout expand each T, b : int = 3) throws Error -> T.Differential where T : IFloat {
^^^^ @keyword.function
     ^^^ @function
         ^^^^ @keyword.operator
              ^ @type.parameter
                 ^^^ @variable.parameter
                       ^^^^^ @keyword.storage.modifier
                             ^^^^^^ @keyword.operator
                                    ^^^^ @keyword.operator
                                         ^ @type.parameter
                                            ^ @variable.parameter
                                                ^^^ @type.builtin
                                                    ^ @operator
                                                      ^ @constant.numeric.integer
                                                         ^^^^^^ @keyword.control.exception
                                                                ^^^^^ @type
                                                                         ^ @type.parameter
                                                                           ^^^^^^^^^^^^ @type
                                                                                        ^^^^^ @keyword.storage.type
                                                                                              ^ @type.parameter
                                                                                                  ^^^^^^ @type
    let a : int = 1, b = countof(T);
    ^^^ @keyword.storage.type
        ^ @variable
            ^^^ @type.builtin
                ^ @operator
                  ^ @constant.numeric.integer
                     ^ @variable
                       ^ @operator
                         ^^^^^^^ @function
                                 ^ @type.parameter
    if (let found = a as IShape) { return found; }
    ^^ @keyword.control.conditional
        ^^^ @keyword.storage.type
            ^^^^^ @variable
                  ^ @operator
                    ^ @variable
                      ^^ @keyword.operator
                         ^^^^^^ @type
                                   ^^^^^^ @keyword.control.return
                                          ^^^^^ @variable
    defer print(a);
    ^^^^^ @keyword.control
          ^^^^^ @function
                ^ @variable
    for (value in values) total += value;
    ^^^ @keyword.control.repeat
         ^^^^^ @variable
               ^^ @keyword.control.repeat
                  ^^^^^^ @variable
                          ^^^^^ @variable
                                ^^ @operator
                                   ^^^^^ @variable
    let twice = (int x) => x * 2;
    ^^^ @keyword.storage.type
        ^^^^^ @variable
              ^ @operator
                 ^^^ @type.builtin
                     ^ @variable.parameter
                        ^^ @operator
                           ^ @variable.parameter
                             ^ @operator
                               ^ @constant.numeric.integer
    let bigger = (int x) => { return x + 1; };
    ^^^ @keyword.storage.type
        ^^^^^^ @variable
               ^ @operator
                  ^^^ @type.builtin
                      ^ @variable.parameter
                         ^^ @operator
                              ^^^^^^ @keyword.control.return
                                     ^ @variable.parameter
                                       ^ @operator
                                         ^ @constant.numeric.integer
    outer: for (;;) { break outer; }
    ^^^^^ @label
           ^^^ @keyword.control.repeat
                      ^^^^^ @keyword.control.repeat
                            ^^^^^ @label
    do { let c = try open(a); } catch (error : Error) { throw error; }
    ^^ @keyword.control.exception
         ^^^ @keyword.storage.type
             ^ @variable
               ^ @operator
                 ^^^ @keyword.control.exception
                     ^^^^ @function
                          ^ @variable
                                ^^^^^ @keyword.control.exception
                                       ^^^^^ @variable.parameter
                                               ^^^^^ @type
                                                        ^^^^^ @keyword.control.exception
                                                              ^^^^^ @variable.parameter
    __target_switch {
    ^^^^^^^^^^^^^^^ @keyword.control.conditional
        case hlsl: __intrinsic_asm "sample";
        ^^^^ @keyword.control.conditional
             ^^^^ @variable
                   ^^^^^^^^^^^^^^^ @keyword
                                   ^^^^^^^^ @string.special
        case spirv: return spirv_asm { OpAdd $$int result $a $b; };
        ^^^^ @keyword.control.conditional
             ^^^^^ @variable
                    ^^^^^^ @keyword.control.return
                           ^^^^^^^^^ @keyword
                                       ^^^^^ @variable
                                             ^^^^^ @variable
                                                   ^^^^^^ @variable
                                                          ^^ @variable
                                                             ^^ @variable
    }
    return a is Box ? no_diff f(a) : fwd_diff(g)(a);
    ^^^^^^ @keyword.control.return
           ^ @variable
             ^^ @keyword.operator
                ^^^ @type
                    ^ @operator
                      ^^^^^^^ @keyword.storage.modifier
                              ^ @function
                                ^ @variable
                                   ^ @operator
                                     ^^^^^^^^ @function.builtin
                                              ^ @variable
                                                 ^ @variable
}

type_param Other : IShape;
^^^^^^^^^^ @keyword.storage.type
           ^^^^^ @type
                   ^^^^^^ @type
namespace a.b { public typedef float Half; }
^^^^^^^^^ @keyword.storage.type
          ^ @namespace
            ^ @namespace
                ^^^^^^ @keyword.storage.modifier
                       ^^^^^^^ @keyword.storage.type
                               ^^^^^ @type.builtin
                                     ^^^^ @type
using a.b;
^^^^^ @keyword
      ^ @namespace
        ^ @namespace
extern struct Later : IShape;
^^^^^^ @keyword.storage.modifier
       ^^^^^^ @keyword.storage.type
              ^^^^^ @type
                      ^^^^^^ @type
[[vk::location(0) vk::index(1)]] float4 both;
  ^^ @namespace
      ^^^^^^^^ @attribute
               ^ @constant.numeric.integer
                  ^^ @namespace
                      ^^^^^ @attribute
                            ^ @constant.numeric.integer
                                 ^^^^^^ @type.builtin
                                        ^^^^ @variable
T operator +<T>(T a, T b, ) where T : IShape { return a; }
^ @type.parameter
  ^^^^^^^^ @keyword
           ^ @operator
             ^ @type.parameter
                ^ @type.parameter
                  ^ @variable.parameter
                     ^ @type.parameter
                       ^ @variable.parameter
                            ^^^^^ @keyword.storage.type
                                  ^ @type.parameter
                                      ^^^^^^ @type
                                               ^^^^^^ @keyword.control.return
                                                      ^ @variable.parameter
