+-----+-------+-----+
| a   | |b|   | c   |
  ^ @markup.heading
        ^^^ @markup.link.label
                ^ @markup.heading
+=====+=======+=====+
| *d* | ``e`` | |   |
  ^^^ @markup.italic
        ^^^^^ @markup.raw.inline
+-----+ f     +-----+
| `g  |       | :h: |
+-----+-------+-----+

====  =====  ====
   i         j
   ^ @markup.heading
             ^ @markup.heading
-----------  ----
k     l      m
^ @markup.heading
      ^ @markup.heading
             ^ @markup.heading
====  =====  ====
*n*   ``o``  p
^^^ @markup.italic
      ^^^^^ @markup.raw.inline

q            |r|
             ^^^ @markup.link.label
      s      `t
====  =====  ====
