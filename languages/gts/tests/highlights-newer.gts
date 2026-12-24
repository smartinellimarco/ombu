import defer * as a from "a";
^^^^^^ @keyword.control.import
       ^^^^^ @keyword.control.import
             ^ @operator
               ^^ @keyword.control.import
                  ^ @namespace
                    ^^^^ @keyword.control.import
                         ^^^ @string
class B<out C> extends D {
^^^^^ @keyword.storage.type
      ^ @type
        ^^^ @keyword.storage.modifier
            ^ @type.parameter
               ^^^^^^^ @keyword
                       ^ @type
  @tracked static accessor e = 1;
  ^^^^^^^^ @attribute
           ^^^^^^ @keyword.storage.modifier
                  ^^^^^^^^ @keyword.storage.modifier
                           ^ @variable.other.member
                             ^ @operator
                               ^ @constant.numeric.integer
  <template>
   ^^^^^^^^ @tag
    {{this.e}}
      ^^^^ @variable.builtin
           ^ @variable.other.member
  </template>
    ^^^^^^^^ @tag
}
{
  using f = g();
  ^^^^^ @keyword.storage.type
        ^ @variable
          ^ @operator
            ^ @function
}
