const App = ({ name }) => (
      ^^^ @function
               ^^^^ @variable.parameter
  <div className={name}>
   ^^^ @tag
       ^^^^^^^^^ @attribute
                 ^ @punctuation.special
                  ^^^^ @variable.parameter
                      ^ @punctuation.special
    <Item key="a" {...name} />
     ^^^^ @constructor
          ^^^ @attribute
                      ^^^^ @variable.parameter
    a &lt;
      ^^^^ @constant.character.escape
  </div>
    ^^^ @tag
);
