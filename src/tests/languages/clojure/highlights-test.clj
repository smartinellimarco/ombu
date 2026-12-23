(ns test {:clj-kondo/ignore true})
^ @punctuation.bracket
  ^ @keyword.control.import
     ^ @namespace

 ; asdf
 ^^^^^^ @comment.line

 #_ abc
 ^^^ @comment.block

(func obj)
 ^^^^ @function
      ^^^ @variable

 #(+ % %1 %& %a)
 ^ @punctuation.bracket
   ^ @operator
;    ^ ^^ ^^ @variable.builtin
             ^^ @comment.line

 abc#
 ^^^^ @variable

 &
 ^ @operator

 ->abc
 ^^^^^ @variable

 ->>abc
 ^^^^^^ @variable

 *1 *2 *3 *e
;^^ ^^ ^^ ^^ @variable.builtin

 .method
 ^^^^^^^ @variable

(.method foo)
 ^^^^^^^ @function.method

(.-field foo)
 ^^^^^^^ @variable.other.member

 Abc/member
 ^^^ @type

(Abc/method)
 ^^^ @type

 Abc
 ^^^ @type

 abc.
 ^^^^ @variable

 ^abc
 ^ @punctuation.special

^java.io.File file
^ @punctuation.special
 ^^^^^^^^^^^^ @type
              ^^^^ @variable

^java.io.File java.io.File.
^ @punctuation.special
 ^^^^^^^^^^^^ @type
              ^^^^ @type

^java.io.File file.
^ @punctuation.special
 ^^^^^^^^^^^^ @type
              ^^^^ @variable

(^java.io.File file)
 ^ @punctuation.special
  ^^^^^^^^^^^^ @type
               ^^^^ @function

(^java.io.File .file foo)
 ^ @punctuation.special
  ^^^^^^^^^^^^ @type
               ^^^^ @function
                     ^^^ @variable

(^java.io.File .-file foo)
 ^ @punctuation.special
  ^^^^^^^^^^^^ @type
               ^^^^ @function
                      ^^^ @variable

(^java.io.File Abc/method foo)
 ^ @punctuation.special
  ^^^^^^^^^^^^ @type
               ^^^ @type
                          ^^^ @variable

 (defn foo [arg1] (+ arg1 1))
;^         ^    ^ ^        ^^ @punctuation.bracket
  ^^^^ @comment.line
       ^^^ @comment.line
;           ^^^^     ^^^^ @variable
                   ^ @comment.line
                          ^ @comment.line

 clojure.core/dfn
 ^^^^^^^^^^^^ @namespace

 clojure.core/defn
 ^^^^^^^^^^^^ @namespace

 any-ns/defn
 ^^^^^^ @namespace
