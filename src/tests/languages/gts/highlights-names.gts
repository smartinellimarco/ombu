interface Sig { name: string }
^^^^^^^^^ @keyword.storage.type
          ^^^ @type
                ^^^^ @variable.other.member
                      ^^^^^^ @type.builtin
const Foo: TOC<Sig> = <template>x</template>;
           ^^^ @type
                      ^ @punctuation.bracket
                       ^^^^^^^^ @tag
class A extends Component<Sig> {
      ^ @type
                          ^^^ @type
  x: number = 1;
  ^ @variable.other.member
     ^^^^^^ @type.builtin
}
