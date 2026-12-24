// TODO
   ^^^^ @comment
/** @param x */
    ^^^^^^ @jsdoc
/a+/;
  ^ @regex
html`<p>${ x }</p>`;
      ^ @html
           ^ @javascript
db.sql`select 1`;
       ^^^^^^ @sql
f(/* css */ `a { color: red }`);
                 ^^^^^ @css
$`ls -l`;
  ^^ @bash
gql`query { a }`;
    ^^^^^ @graphql
graphql("query { a }");
         ^^^^^ @graphql
styled.div`color: ${ x };`;
           ^^^^^ @css
                     ^ @javascript
styled(A).attrs({})`color: red;`;
                    ^^^^^ @css
a.innerHTML = "<p></p>";
                ^ @html
a.querySelector("p.a");
                 ^ @css
@Component({ template: `<p></p>`, styles: [`p {}`] }) class A {}
                         ^ @angular
                                            ^ @css
<style jsx>{`p { color: red }`}</style>;
             ^ @css
css`
  ${ mixin }
     ^^^^^ @javascript
  &:hover { width: ${ w }px; ${ other }; }
  ^ @css
                      ^ @javascript
                         ^^ @css
                                ^^^^^ @javascript
`;
sql("a = \"b\"\nor c");
      ^ @sql
           ^ @sql
                ^^ @sql
svg`<path d=${ x }></path>`;
     ^^^^ @html
               ^ @javascript
                    ^^^^ @html
