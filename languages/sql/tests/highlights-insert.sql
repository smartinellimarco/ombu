begin;
^^^^^ @keyword
insert into a rows;
^^^^^^ @keyword
       ^^^^ @keyword
            ^ @type
              ^^^^ @keyword
insert into b (c) rows on conflict do nothing returning *;
^^^^^^ @keyword
       ^^^^ @keyword
            ^ @type
               ^ @variable.other.member
                  ^^^^ @variable
                       ^^^^^^^^^^^ @keyword
                                   ^^ @keyword
                                      ^^^^^^^ @keyword
                                              ^^^^^^^^^ @keyword
                                                        ^ @operator
copy d from stdin
^^^^ @keyword
     ^ @type
       ^^^^ @keyword
            ^^^^^ @keyword
