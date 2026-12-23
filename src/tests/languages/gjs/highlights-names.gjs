import Component from '@glimmer/component';
^^^^^^ @keyword.control.import
                 ^^^^ @keyword.control.import
                      ^^^^^^^^^^^^^^^^^^^^ @string
const Foo = <template>x</template>;
^^^^^ @keyword.storage.type
      ^^^ @type
            ^ @punctuation.bracket
             ^^^^^^^^ @tag
                     ^ @punctuation.bracket
                       ^^ @punctuation.bracket
export default class A extends Component {
^^^^^^ @keyword.control.import
       ^^^^^^^ @keyword.control.import
               ^^^^^ @keyword.storage.type
                     ^ @type
                       ^^^^^^^ @keyword
  @tracked x = 1;
  ^ @attribute
   ^^^^^^^ @attribute
           ^ @variable.other.member
               ^ @constant.numeric.integer
  get y() { return this.x; }
  ^^^ @keyword.storage.modifier
      ^ @function.method
            ^^^^^^ @keyword.control.return
                   ^^^^ @variable.builtin
                       ^ @punctuation.delimiter
                        ^ @variable.other.member
  <template>
  ^ @punctuation.bracket
    a
  </template>
  ^^ @punctuation.bracket
    ^^^^^^^^ @tag
}
