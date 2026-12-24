// TODO
^^^^^^^ @comment
/** @param {string} a */
^^^^^^^^^^^^^^^^^^^^^^^^ @jsdoc
const q = sql`select 1 from ${t}`;
^^^^^^^^^^^^^^ @tsrx
              ^^^^^^^^^^^^^^ @sql
                            ^^^^^^ @tsrx
const c = css`a { color: red; }`;
^^^^^^^^^^^^^^ @tsrx
              ^^^^^^^^^^^^^^^^^ @css
                               ^^ @tsrx
const g = gql(`query { a }`);
^^^^^^^^^^^^^^^ @tsrx
               ^^^^^^^^^^^ @graphql
                          ^^^ @tsrx
const h = /* html */ `<b>c</b>`;
^^^^^^^^^^ @tsrx
          ^^^^^^^^^^ @comment
                     ^ @tsrx
                      ^^^^^^^^ @html
                              ^^ @tsrx
const r = /a+/g;
^^^^^^^^^^^ @tsrx
           ^^ @regex
             ^^^ @tsrx
el.innerHTML = "<i>\"</i>";
^^^^^^^^^^^^^^^^ @tsrx
                ^^^ @html
                   ^ @tsrx
                    ^^^^^ @html
                         ^^ @tsrx
const s = <style>.a { color: red; }</style>;
^^^^^^^^^^^^^^^^^ @tsrx
                 ^^^^^^^^^^^^^^^^^^ @css
                                   ^^^^^^^^^ @tsrx
const j = <script>let a = 1;</script>;
^^^^^^^^^^^^^^^^^^ @tsrx
                  ^^^^^^^^^^ @typescript
                            ^^^^^^^^^^ @tsrx
