pub type Cat {
^ @keyword.storage.modifier
    ^^^^ @keyword.storage.type
         ^^^ @type
             ^ @punctuation.bracket
  Cat(name: String, cuteness: Int)
  ^ @type.enum.variant
     ^ @punctuation.bracket
      ^^^^ @variable.other.member
          ^ @punctuation.delimiter
            ^^^^^^ @type.builtin
                  ^ @punctuation.delimiter
                    ^^^^^^^^ @variable.other.member
                            ^ @punctuation.delimiter
                              ^^^ @type.builtin
                                 ^ @punctuation.bracket
}

fn cats() {
  Cat(name: "Nubi", cuteness: 2001)
  ^ @type.enum.variant
     ^ @punctuation.bracket
      ^^^^ @variable.other.member
          ^ @punctuation.delimiter
            ^^^^^^ @string
                  ^ @punctuation.delimiter
                    ^^^^^^^^ @variable.other.member
                            ^ @punctuation.delimiter
                              ^^^^ @constant.numeric.integer
                                  ^ @punctuation.bracket
  Cat("Ginny", 1950)
  ^ @type.enum.variant
     ^ @punctuation.bracket
      ^^^^^^^ @string
             ^ @punctuation.delimiter
               ^^^^ @constant.numeric.integer
                   ^ @punctuation.bracket
}

type Box(inner_type) {
^ @keyword.storage.type
     ^^^ @type
        ^ @punctuation.bracket
         ^^^^^^^^^^ @type.parameter
                   ^ @punctuation.bracket
                     ^ @punctuation.bracket
  Box(inner: inner_type)
  ^ @type.enum.variant
     ^ @punctuation.bracket
      ^^^^^ @variable.other.member
           ^ @punctuation.delimiter
             ^^^^^^^^^^ @type.parameter
                       ^ @punctuation.bracket
}

pub opaque type Counter {
^ @keyword.storage.modifier
    ^^^^^^ @keyword.storage.modifier
           ^^^^ @keyword.storage.type
                ^^^^^^^ @type
                        ^ @punctuation.bracket
  Counter(value: Int)
}

pub fn have_birthday(person) {
  Person(..person, age: person.age + 1, is_happy: True)
  ^ @type.enum.variant
        ^ @punctuation.bracket
         ^^ @operator
           ^^^^^^ @variable.parameter
                 ^ @punctuation.delimiter
                   ^^^ @variable.other.member
                      ^ @punctuation.delimiter
                        ^^^^^^ @variable.parameter
                              ^ @punctuation.delimiter
                               ^^^ @variable.other.member
                                   ^ @operator
                                     ^ @constant.numeric.integer
                                      ^ @punctuation.delimiter
                                        ^^^^^^^^ @variable.other.member
                                                ^ @punctuation.delimiter
                                                  ^^^^ @constant.builtin.boolean
                                                      ^ @punctuation.bracket
}
