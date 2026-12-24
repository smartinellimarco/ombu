---
^^^ @markdown
a: 1
^ @yaml
---

# a *b*
     ^ @markdown_inline

```rust
let a;
^^^ @rust
```

```rust
{{#include a.rs}}
   ^^^^^^^ @markdown
```

```
#!/usr/bin/env python3
import os
^^^^^^ @python
```

<div>
 ^^^ @html
