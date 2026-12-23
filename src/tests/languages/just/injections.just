# TODO
  ^^^^ @comment
a := `echo "x"`
      ^^^^ @bash
b:
    echo "$x"
    ^^^^ @bash
c:
    #!/usr/bin/env python3
    import os
    ^^^^^^ @python
d:
    #!/usr/bin/env node
    let a = 1
    ^^^ @javascript
