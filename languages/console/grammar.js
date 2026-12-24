// inherits: _session

// Who is where, before the sign
const WHO = /(\([^)\s]+\) ?)?([\w.-]+@[^\s$#%>]+( [~\/][^\s$#%>]*)?|\[[^\]\r\n]+\]|[~\/][^\s$#%>]*|(ba|z|k)?sh[\d.-]*)? ?/;

module.exports = grammar({
  name: "console",

  extras: _ => [],

  rules: session({
    shell: {
      start: seq(WHO, /[$%#>❯➜][ \t]/),
      goes_on: /> /,
      // A \ at its end goes on in the next line
      typed: /([^\\\r\n]|\\[^\r\n]|\\\r?\n)+/,
    },
    powershell: { start: /PS( [^\r\n>]*)?> ?/, goes_on: />> ?/, typed: /([^`\r\n]|`[^\r\n]|`\r?\n)+/ },
    batch: { start: /[A-Za-z]:\\[^\r\n>]*> ?/, goes_on: /More\? /, typed: /([^^\r\n]|\^[^\r\n]|\^\r?\n)+/ },
  }),
});
