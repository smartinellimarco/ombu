import "@typespec/http";
^^^^^^ @keyword.control.import
       ^^^^^^^^^^^^^^^^ @string.special.path
using TypeSpec.Http;
^^^^^ @keyword.control.import
      ^^^^^^^^ @namespace
/** doc */
^^^^^^^^^^ @comment.block.documentation
@service(#{ title: "a" })
^^^^^^^^ @attribute
         ^^ @punctuation.bracket
            ^^^^^ @variable.other.member
namespace Foo.Bar;
^^^^^^^^^ @keyword.storage.type
          ^^^ @namespace
// note
^^^^^^^ @comment.line
model Pet<T extends object = {}> extends Base {
^^^^^ @keyword.storage.type
      ^^^ @type
         ^ @punctuation.bracket
          ^ @type.parameter
            ^^^^^^^ @keyword
                    ^^^^^^ @type
                                         ^^^^ @type
  @key id: int32;
  ^^^^ @attribute
       ^^ @variable.other.member
           ^^^^^ @type.builtin
  name?: string = "x";
      ^ @operator
                ^ @operator
  ...Other;
  ^^^ @operator
     ^^^^^ @type
}
enum Color { Red: "red" }
^^^^ @keyword.storage.type
     ^^^^^ @type
             ^^^ @type.enum.variant
union U { a: string, b: 1.5 }
^^^^^ @keyword.storage.type
          ^ @type.enum.variant
                        ^^^ @constant.numeric.float
scalar uuid extends string;
^^^^^^ @keyword.storage.type
       ^^^^ @type
alias A = Pet<string> & Http.B;
^^^^^ @keyword.storage.type
      ^ @type
                      ^ @operator
                        ^^^^ @namespace
interface I { op read(@path id: string): Pet; }
^^^^^^^^^ @keyword.storage.type
              ^^ @keyword.function
                 ^^^^ @function.method
                            ^^ @variable.parameter
op foo(a: true): void;
   ^^^ @function
          ^^^^ @constant.builtin.boolean
                 ^^^^ @type.builtin
const c = #["a", 1];
^^^^^ @keyword.storage.type
      ^ @constant
          ^^ @punctuation.bracket
                 ^ @constant.numeric.integer
extern dec track(target: unknown, name: valueof string);
^^^^^^ @keyword.storage.modifier
       ^^^ @keyword.function
           ^^^^^ @attribute
                 ^^^^^^ @variable.parameter
                                        ^^^^^^^ @keyword.operator
@@doc(Pet, "a \n");
^^ @attribute
  ^^^ @attribute
              ^^ @constant.character.escape
