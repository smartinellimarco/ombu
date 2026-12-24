export const a = 1;
             ^ @name
             ^^^^^ @definition.constant
export component B(c: string, d: number) @{
^ @function.around +4
       ^ @definition.function +4
                 ^ @name
                   ^^^^^^^^^ @parameter.inside
                   ^^^^^^^^^^ @parameter.around
                              ^^^^^^^^^ @parameter.around
                              ^^^^^^^^^ @parameter.inside
                                         ^ @fold +4
                                         ^ @function.inside +4
  <e f="g">
  ^ @fold +2
  ^ @xml-element.around +2
     ^^^^^ @entry.around
       ^^^ @entry.inside
    <h />
    ^ @xml-element.inside +1
    ^^^^^ @xml-element.around
    ^^^^^ @xml-element.inside
  </e>
}
class C {
^ @class.around +4
^ @definition.class +4
      ^ @name
        ^ @class.inside +4
        ^ @fold +4
  d<T>(e: T) {
  ^ @name
  ^ @definition.method +2
  ^ @function.around +2
    ^ @parameter.around
    ^ @parameter.inside
       ^^^^ @parameter.around
       ^^^^ @parameter.inside
             ^ @fold +2
             ^ @function.inside +2
    return [1, 2];
            ^ @entry.inside
            ^^ @entry.around
               ^ @entry.around
               ^ @entry.inside
  }
}
interface F { g(): void; h: string }
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.interface
          ^ @name
            ^^^^^^^^^^^^^^^^^^^^^^^^ @class.inside
              ^ @name
              ^^^^^^^^^ @definition.method
                         ^^^^^^^^^ @entry.around
                            ^^^^^^ @entry.inside
enum I { J, K = 1 }
^^^^^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^^^^^ @definition.enum
     ^ @name
       ^^^^^^^^^^^^ @class.inside
         ^ @entry.around
         ^ @entry.inside
            ^^^^^ @entry.around
                ^ @entry.inside
// a
^^^^ @comment.around
^^^^ @comment.inside
it("b", () => { c(); });
^^^^^^^^^^^^^^^^^^^^^^^ @test.around
   ^^^ @parameter.inside
   ^^^^ @parameter.around
        ^^^^^^^^^^^^^^ @function.around
        ^^^^^^^^^^^^^^ @parameter.around
        ^^^^^^^^^^^^^^ @parameter.inside
              ^^^^^^^^ @function.inside
              ^^^^^^^^ @test.inside
