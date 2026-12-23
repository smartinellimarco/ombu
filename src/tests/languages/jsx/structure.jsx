const App = () => (
      ^ @definition.function +7
      ^^^ @name
            ^ @fold +7
            ^ @function.around +7
                  ^ @function.inside +7
  <div>
  ^ @fold +5
  ^ @xml-element.around +5
    <Item a="b" />
    ^ @xml-element.inside +3
    ^^^^^^^^^^^^^^ @xml-element.around
    ^^^^^^^^^^^^^^ @xml-element.inside
    <p>
    ^ @fold +2
    ^ @xml-element.around +2
       ^ @xml-element.inside +2
      a
    </p>
  </div>
);
