trigger A on Account (before insert) {
^ @definition.function +2
^ @function.around +2
        ^ @name
                                     ^ @fold +2
                                     ^ @function.inside +2
    b(new Integer[]{ 1, 2 });
      ^^^^^^^^^^^^^^^^^^^^^ @parameter.around
      ^^^^^^^^^^^^^^^^^^^^^ @parameter.inside
                     ^ @entry.inside
                     ^^ @entry.around
                        ^ @entry.around
                        ^ @entry.inside
}
