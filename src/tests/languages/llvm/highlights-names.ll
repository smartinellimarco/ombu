; note
^^^^^^ @comment.line
source_filename = "a.c"
^^^^^^^^^^^^^^^ @keyword.directive
                  ^^^^^ @string
target triple = "x86_64"
^^^^^^ @keyword.directive
       ^^^^^^ @keyword.directive
%struct.a = type { i32, [4 x i8]*, ptr }
^^^^^^^^^ @type
            ^^^^ @keyword.storage.type
                   ^^^ @type.builtin
                         ^ @constant.numeric.integer
                           ^ @operator
                                ^ @operator
@.str = private unnamed_addr constant [3 x i8] c"a\0A\00", align 1
^^^^^ @variable
        ^^^^^^^ @keyword.storage.modifier
                ^^^^^^^^^^^^ @keyword.storage.modifier
                             ^^^^^^^^ @keyword.storage.type
                                               ^^^^^^^^^^ @string
                                                           ^^^^^ @keyword.storage.modifier
define dso_local i32 @main(i32 noundef %argc, ptr %1) #0 {
^^^^^^ @keyword.function
       ^^^^^^^^^ @keyword.storage.modifier
                     ^^^^^ @function
                               ^^^^^^^ @attribute
                                       ^^^^^ @variable.parameter
                                                      ^^ @attribute
entry:
^^^^^^ @label
  %a = alloca i32, align 4
  ^^ @variable
       ^^^^^^ @keyword.operator
  %cmp = icmp eq i32 %argc, 1
         ^^^^ @keyword.operator
              ^^ @keyword.storage.modifier
                     ^^^^^ @variable.parameter
  br i1 %cmp, label %then, label %end
  ^^ @keyword.control
        ^^^^ @variable
              ^^^^^ @type.builtin
                    ^^^^^ @label
then:
  %r = call i32 (ptr, ...) @printf(ptr @.str), !dbg !1
       ^^^^ @keyword.operator
                      ^^^ @operator
                           ^^^^^^^ @function
                                       ^^^^^ @variable
                                               ^^^^ @label
                                                    ^^ @label
  %x = fadd fast float 1.5e0, undef
       ^^^^ @keyword.operator
            ^^^^ @keyword.storage.modifier
                       ^^^^^ @constant.numeric.float
                              ^^^^^ @constant.builtin
  br label %end
end:
  %p = phi i32 [ 0, %entry ], [ %r, %then ]
       ^^^ @keyword.operator
                    ^^^^^^ @label
  ret i32 %p
  ^^^ @keyword.control.return
          ^^ @variable
}
attributes #0 = { nounwind }
^^^^^^^^^^ @keyword.storage.type
           ^^ @attribute
                  ^^^^^^^^ @attribute
!1 = !DILocation(line: 3, scope: !0)
^^ @label
     ^^^^^^^^^^^ @type
                 ^^^^ @variable.other.member
                     ^ @punctuation.delimiter
                       ^ @constant.numeric.integer
