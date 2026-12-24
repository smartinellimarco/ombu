__attributeTarget(ParamDecl)
^^^^^^^^^^^^^^^^^ @attribute
                  ^^^^^^^^^ @variable
attribute_syntax [NodeArraySize(count: int = 0)] : NodeArraySizeAttribute;
^^^^^^^^^^^^^^^^ @keyword.storage.type
                  ^^^^^^^^^^^^^ @attribute
                                ^^^^^ @variable.parameter
                                       ^^^ @type.builtin
                                           ^ @operator
                                             ^ @constant.numeric.integer
                                                   ^^^^^^^^^^^^^^^^^^^^^^ @type
layout(local_size_x = 1) in;
^^^^^^ @keyword.storage.modifier
       ^^^^^^^^^^^^ @attribute
                    ^ @operator
                      ^ @constant.numeric.integer
                         ^^ @keyword.storage.modifier
layout(std140, binding = 0) uniform Block { float4 color; } block;
^^^^^^ @keyword.storage.modifier
       ^^^^^^ @attribute
               ^^^^^^^ @attribute
                       ^ @operator
                         ^ @constant.numeric.integer
                            ^^^^^^^ @keyword.storage.modifier
                                    ^^^^^ @type
                                            ^^^^^^ @type.builtin
                                                   ^^^^^ @variable.other.member
                                                            ^^^^^ @variable
groupshared functype(int, in float) -> int callback;
^^^^^^^^^^^ @keyword.storage.modifier
            ^^^^^^^^ @keyword.function
                     ^^^ @type.builtin
                          ^^ @keyword.storage.modifier
                             ^^^^^ @type.builtin
                                       ^^^ @type.builtin
                                           ^^^^^^^^ @variable
enum Level : uint8_t, IShown { low }
^^^^ @keyword.storage.type
     ^^^^^ @type
             ^^^^^^^ @type.builtin
                      ^^^^^^ @type
                               ^^^ @type.enum.variant
int first<each T>(T a) where optional nonempty(T) { return 1; }
^^^ @type.builtin
    ^^^^^ @function
          ^^^^ @keyword.operator
               ^ @type
                  ^ @type
                    ^ @variable.parameter
                       ^^^^^ @keyword.storage.type
                             ^^^^^^^^ @keyword.storage.modifier
                                      ^^^^^^^^ @function
                                               ^ @constant
                                                    ^^^^^^ @keyword.control.return
                                                           ^ @constant.numeric.integer
int second<let N : int, each T>() where countof(T) == N { return 2; }
^^^ @type.builtin
    ^^^^^^ @function
           ^^^ @keyword.storage.type
               ^ @constant
                   ^^^ @type.builtin
                        ^^^^ @keyword.operator
                             ^ @type
                                  ^^^^^ @keyword.storage.type
                                        ^^^^^^^ @function
                                                ^ @constant
                                                   ^^ @operator
                                                      ^ @type
                                                          ^^^^^^ @keyword.control.return
                                                                 ^ @constant.numeric.integer
int third<T>(T a) where T(int) implicit { return alignof(T, Std430DataLayout); }
^^^ @type.builtin
    ^^^^^ @function
          ^ @type.parameter
             ^ @type
               ^ @variable.parameter
                  ^^^^^ @keyword.storage.type
                        ^ @function
                          ^^^ @type.builtin
                               ^^^^^^^^ @attribute
                                          ^^^^^^ @keyword.control.return
                                                 ^^^^^^^ @keyword.operator
                                                         ^ @type
                                                            ^^^^^^^^^^^^^^^^ @type
__generic<T>
^^^^^^^^^ @keyword.storage.type
          ^ @type
__intrinsic_type(RuntimeArray)
^^^^^^^^^^^^^^^^ @attribute
                 ^^^^^^^^^^^^ @variable
public struct List {
^^^^^^ @keyword.storage.modifier
       ^^^^^^ @keyword.storage.type
              ^^^^ @type
    __intrinsic_op(getCount)
    ^^^^^^^^^^^^^^ @attribute
                   ^^^^^^^^ @variable
    int count();
    ^^^ @type.builtin
        ^^^^^ @function.method
    __deinit { release(); }
    ^^^^^^^^ @keyword.function
               ^^^^^^^ @function
}
struct [raypayload] Payload { float a; };
^^^^^^ @keyword.storage.type
        ^^^^^^^^^^ @attribute
                    ^^^^^^^ @type
                              ^^^^^ @type.builtin
                                    ^ @variable.other.member
int layout_of(Layout layout) { return layout.size; }
^^^ @type.builtin
    ^^^^^^^^^ @function
              ^^^^^^ @type
                     ^^^^^^ @variable.parameter
                               ^^^^^^ @keyword.control.return
                                      ^^^^^^ @variable.parameter
                                             ^^^^ @variable.other.member
