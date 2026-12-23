insert data { :a :b :c } ;
^^^^^^ @keyword
       ^^^^ @keyword
               ^ @constant
                  ^ @variable.other.member
                     ^ @constant
delete data { :a :b :c } ;
^^^^^^ @keyword
delete where { ?a :b ?c } ;
       ^^^^^ @keyword
               ^ @variable
                ^ @variable
                      ^ @variable
prefix v: <http://example.org/v#>
^^^^^^ @keyword.storage.type
       ^ @namespace
          ^^^^^^^^^^^^^^^^^^^^^^^ @string.special.url
insert { ?a v:select ?b } where { ?a v:data ?b }
              ^^^^^^ @variable.other.member
                      ^ @variable
                                       ^^^^ @variable.other.member
