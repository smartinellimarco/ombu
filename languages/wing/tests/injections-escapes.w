let r = regex.compile("^a\\d\"(b)$");
^^^^^^^^^^^^^^^^^^^^^^^ @wing
                       ^^ @regex
                         ^ @wing
                          ^^ @regex
                            ^ @wing
                             ^^^^^ @regex
                                  ^^^ @wing
let s = regex.compile(#"^a\\d{2}");
^^^^^^^^^^^^^^^^^^^^^^^^ @wing
                        ^^ @regex
                          ^ @wing
                           ^^^^^ @regex
                                ^^^ @wing
