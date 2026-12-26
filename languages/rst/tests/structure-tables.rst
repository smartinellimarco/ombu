+---+---+
^ @fold +2
| a | b |
  ^ @entry.around
  ^ @entry.inside
      ^ @entry.around
      ^ @entry.inside
+---+---+

==  ==
^ @fold +2
c   d
^ @entry.around
^ @entry.inside
    ^ @entry.around
    ^ @entry.inside
==  ==

-e  f
^^^^^ @entry.around
    ^ @entry.inside
