// inherits: _session

module.exports = grammar({
  name: "pycon",

  extras: _ => [],

  rules: session({
    python: { start: />>>[ \t]?|In \[\d+\]:[ \t]?/, goes_on: /[.]{3}[ \t]?| +[.]{3}:[ \t]?/, typed: /[^\r\n]+/ },
  }),
});
