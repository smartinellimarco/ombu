import source a from "a";
^^^^^^ @keyword.control.import
       ^^^^^^ @keyword.control.import
              ^ @variable
                ^^^^ @keyword.control.import
                     ^^^ @string
class B extends C {
^^^^^ @keyword.storage.type
      ^ @type
        ^^^^^^^ @keyword
                ^ @type
  accessor d;
  ^^^^^^^^ @keyword.storage.modifier
           ^ @variable.other.member
  <template>{{this.d}}</template>
   ^^^^^^^^ @tag
              ^^^^ @variable.builtin
                   ^ @variable.other.member
                        ^^^^^^^^ @tag
}
using e = f();
^^^^^ @keyword.storage.type
      ^ @variable
        ^ @operator
          ^ @function
