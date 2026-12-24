// a
^^^^ @comment.line
scenario B observes c {
^^^^^^^^ @keyword.storage.type
         ^ @type
           ^^^^^^^^ @keyword
                    ^ @constant
  start hot state D {
  ^^^^^ @keyword.storage.modifier
        ^^^ @keyword.storage.modifier
            ^^^^^ @keyword.storage.type
                  ^ @label
    on c goto E;
    ^^ @keyword
       ^ @constant
         ^^^^ @keyword
              ^ @label
  }
  cold state E { }
  ^^^^ @keyword.storage.modifier
       ^^^^^ @keyword.storage.type
             ^ @label
}

machine F {
^^^^^^^ @keyword.storage.type
        ^ @type
  fun g() {
  ^^^ @keyword.function
      ^ @function
    h(new I((j = 3)));
    ^ @function
      ^^^ @keyword.operator
          ^ @type
             ^ @variable.other.member
               ^ @operator
                 ^ @constant.numeric.integer
  }
}
