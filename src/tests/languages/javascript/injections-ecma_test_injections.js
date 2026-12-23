html`<p></p>`;
      ^ @html
html(`<p></p>`);
      ^ @html
svg`<p></p>`;
      ^ @xml
svg(`<p></p>`);
      ^ @javascript

html`<div>${body}</div>`;
      ^ @html
                  ^ @html

css`color: ${color};`;
    ^ @css

// content after a substitution is part of the injected document
`#graphql query B { b ${frag} c }`;
          ^ @graphql
                              ^ @javascript
