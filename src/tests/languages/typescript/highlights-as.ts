import * as foo from 'foo';
         ^ @keyword.control.import

export { foo as bar };
             ^ @keyword.control.import

const n = 5 as number;
            ^ @keyword.operator
