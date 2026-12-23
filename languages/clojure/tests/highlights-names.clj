(ns foo.bar (:require [clojure.string :as s]))
 ^^ @keyword.control.import
    ^^^^^^^ @namespace
                       ^^^^^^^^^^^^^^ @namespace
; a
^^^ @comment.line
(def ^String x "a")
 ^^^ @keyword.storage.type
     ^ @punctuation.special
      ^^^^^^ @type
             ^ @variable
               ^^^ @string
(defn- run "doc" [a & b]
 ^^^^^ @keyword.function
       ^^^ @function
                  ^ @variable.parameter
                    ^ @operator
                      ^ @variable.parameter
  (let [y (inc a) z :key]
   ^^^ @keyword
           ^^^ @function.builtin
                    ^^^^ @string.special.symbol
    (if true (s/join #(* % 2)) nil)
     ^^ @keyword.control.conditional
        ^^^^ @constant.builtin.boolean
              ^ @namespace
                ^^^^ @function
                     ^ @punctuation.bracket
                      ^ @punctuation.bracket
                       ^ @operator
                         ^ @variable.builtin
                               ^^^ @constant.builtin
    (.toUpperCase "b") (Foo. 1.5)
     ^^^^^^^^^^^^ @function.method
                  ^^^ @string
                        ^^^^ @constructor
                             ^^^ @constant.numeric
    (-> a (go \\c) (.-field b))
     ^^ @function.macro
           ^^ @function
              ^^ @constant.character
                    ^^^^^^^ @variable.other.member
    (throw @y 'q `(~a ~@b) *out*)))
     ^^^^^ @keyword.control.exception
           ^ @operator
              ^ @operator
                 ^ @operator
                   ^ @operator
                      ^^ @operator
                           ^^^^^ @variable.builtin
(defprotocol P (m [a]))
 ^^^^^^^^^^^ @keyword.storage.type
             ^ @type
                ^ @function
(for [a b] (and a #"[a-z]"))
 ^^^ @keyword.control.repeat
            ^^^ @keyword.operator
                  ^^ @string.regexp
