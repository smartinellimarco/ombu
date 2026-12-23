import re

re_test = re.compile(r"^(?P<year>\d{4}) (?P<day>\d) \w\s{,3}$")
                                     ^ @punctuation.bracket
re_test = re.compile(
    # comment
      ^ @comment.line
    r"^(?P<year>\d{4}){1}"
      ^ @operator
    # comment
      ^ @comment.line
    r"(?P<day>\d) \w\s{,3}"
      ^ @punctuation.bracket
    # comment
      ^ @comment.line
)
# interpolation
print("foo %s bar %d" % ("arg1", 2))
           ^ @string
