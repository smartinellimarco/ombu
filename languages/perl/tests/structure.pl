# a
^^^ @comment.around
^^^ @comment.inside
sub b {
^ @definition.function +2
^ @function.around +2
    ^ @name
      ^ @fold +2
      ^ @function.inside +2
    c(1, 2);
      ^ @entry.inside
      ^^ @entry.around
         ^ @entry.around
         ^ @entry.inside
}

my %d = (e => 1, f => 2);
         ^ @entry.around
         ^ @entry.inside
              ^ @entry.inside
              ^^ @entry.around
                 ^ @entry.around
                 ^ @entry.inside
                      ^ @entry.around
                      ^ @entry.inside
