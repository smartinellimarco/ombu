import re
^^^^^^^^^ @python

re_test = re.compile(r"^(?P<year>\d{4}) (?P<day>\d) \w\s{,3}$")
^^^^^^^^^^^^^^^^^^^^^^^ @python
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @regex
                                                             ^^ @python
re_test = re.compile(
^^^^^^^^^^^^^^^^^^^^^ @python
    # comment
    ^^^^^^^^^ @comment
    r"^(?P<year>\d{4}) "
    ^^ @python
      ^^^^^^^^^^^^^^^^^ @regex
                       ^ @python
    # comment
    ^^^^^^^^^ @comment
    r"(?P<day>\d) \w\s{,3}$"
    ^^ @python
      ^^^^^^^^^^^^^^^^^^^^^ @regex
                           ^ @python
    # comment
    ^^^^^^^^^ @comment
    # comment
    ^^^^^^^^^ @comment
)
^ @python
a.a(
^^^^ @python
    f"<td class=\"a{a}\">{a}</td>"
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @python
    f"<td class=\"a{a}\">{a}</td>"
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @python
    f"<td class=\"a{a}\">{a}</td>"
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @python
    f"<td class=\"a{a}\">{a}</td>"
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @python
    f"<td class=\"a{a}\">{a}</td>"
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @python
    f"<td class=\"a{a}\">{a}</td>"
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @python
    f"<td class=\"a{a}\">{a}</td>"
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @python
    f"<td class=\"a{a}\">{a}</td>"
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @python
)
^ @python
print("foo %s bar %d" % ("arg1", 2))
^^^^^^^ @python
       ^^^^^^^^^^^^^ @printf
                    ^^^^^^^^^^^^^^^^ @python
re.search("\\(\"a", b)
^^^^^^^^^^^^ @python
            ^^ @regex
              ^ @python
               ^^ @regex
                 ^^^^^ @python
