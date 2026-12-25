// The last line of a file can have no end, and many grammars want one. With `...last_line(upstream)` in its
// rules, a grammar takes `_file_end` too where something is before the end of a line. It is an external, which
// `scanner.h` knows how to find. A grammar can have its own ones for the end of a line and of the file.
const LINE_ENDS = ["\\n", "\\r?\\n", "\\r\\n", "[\\r\\n]+", "\n", "\r", "\r\n", "\0"];

const last_line = ({ grammar: { rules } }, its = { line_end: "_line_end", file_end: "_file_end" }) => {
  const file_end = { type: "SYMBOL", name: its.file_end };

  const is_line_end = rule => {
    if (rule.type === "SYMBOL") {
      return rule.name === its.line_end || (rule.name in rules && is_line_end(rules[rule.name]));
    }

    if (rule.type === "CHOICE") {
      return rule.members.every(is_line_end);
    }

    return rule.content ? rule.type !== "REPEAT" && is_line_end(rule.content) : LINE_ENDS.includes(rule.value);
  };

  // `choice($.recipe, "\n")`
  const can_be_line_end = rule =>
    is_line_end(rule) || (rule.type === "CHOICE" && rule.members.some(is_line_end));

  const can_be_nothing = rule =>
    ["BLANK", "REPEAT"].includes(rule.type) ||
    (rule.type === "CHOICE" && rule.members.some(can_be_nothing)) ||
    (rule.type === "SEQ" && rule.members.every(can_be_nothing)) ||
    (rule.content !== undefined && can_be_nothing(rule.content));

  // `/.*/`, the rest of a line
  const is_rest = rule => rule.type === "PATTERN" && /(\.|\[\^(\\r)?\\n\])[*+]$/.test(rule.value);

  // What is before the end of a line in a token that is the rest of one, as `/.*\n/`
  const without_end = rule => {
    if (rule.type === "PATTERN") {
      const line = { ...rule, value: rule.value.replace(/\\n$/, "") };

      return line.value !== rule.value && is_rest(line) ? line : undefined;
    }

    if (rule.type === "SEQ") {
      const [last, ...line] = rule.members.toReversed();
      const it = without_end(last);

      if (it) {
        return { ...rule, members: [...line.toReversed(), it] };
      }

      return is_line_end(last) && is_rest(line[0]) ? { ...rule, members: line.toReversed() } : undefined;
    }

    const content = rule.content && without_end(rule.content);

    return content && { ...rule, content };
  };

  // A token has to have something: `/.*\n/` can be a blank line, and `/.*/` nothing
  const with_something = rule => {
    if (rule.type === "PATTERN") {
      return { ...rule, value: rule.value.replace(/\*$/, "+") };
    }

    if (rule.type === "SEQ") {
      return rule.members.length === 1 ? with_something(rule.members[0]) : rule;
    }

    return { ...rule, content: with_something(rule.content) };
  };

  const closed = rule => {
    if (rule.type === "PATTERN" || rule.type.includes("TOKEN")) {
      const line = without_end(rule);

      return line ? choice(rule, seq(with_something(line), file_end)) : rule;
    }

    if (rule.type === "SEQ") {
      const members = rule.members.map(closed);
      const at = members.findLastIndex(it => !can_be_nothing(it));

      if (at < 0 || !can_be_line_end(members[at])) {
        return { ...rule, members };
      }

      const line = members.slice(0, at);

      if (!line.every(can_be_nothing)) {
        return { ...rule, members: [...line, choice(members[at], file_end), ...members.slice(at + 1)] };
      }

      // A blank line has its end, and what can be nothing is there when only the file ends
      const [first, ...more] = line;

      return first?.type === "CHOICE" && more.length === 0
        ? choice(
            { ...rule, members },
            seq({ ...first, members: first.members.filter(it => it.type !== "BLANK") }, file_end),
          )
        : { ...rule, members };
    }

    if (rule.members) {
      return { ...rule, members: rule.members.map(closed) };
    }

    return rule.content ? { ...rule, content: closed(rule.content) } : rule;
  };

  return Object.fromEntries(Object.entries(rules).map(([name, rule]) => [name, () => closed(rule)]));
};
