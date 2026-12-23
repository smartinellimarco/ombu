PREFIX : <http://example.org/>
^^^^^^ @keyword.storage.type
         ^^^^^^^^^^^^^^^^^^^^^ @string.special.url
LOAD SILENT <http://example.org/data> INTO GRAPH :copy ;
^^^^ @keyword
     ^^^^^^ @keyword
            ^^^^^^^^^^^^^^^^^^^^^^^^^ @string.special.url
                                      ^^^^ @keyword
                                           ^^^^^ @keyword
                                                  ^^^^ @constant
CLEAR DEFAULT ;
^^^^^ @keyword
      ^^^^^^^ @keyword
DROP GRAPH :old ;
^^^^ @keyword
            ^^^ @constant
CREATE GRAPH :new ;
^^^^^^ @keyword
              ^^^ @constant
ADD :a TO DEFAULT ;
^^^ @keyword
     ^ @constant
       ^^ @keyword
MOVE :a TO :b ;
^^^^ @keyword
            ^ @constant
COPY GRAPH :a TO :b ;
^^^^ @keyword
INSERT DATA { :a :name "b" . GRAPH :g { :c a :Dog } } ;
^^^^^^ @keyword
       ^^^^ @keyword
                  ^^^^ @variable.other.member
                       ^^^ @string
                                    ^ @constant
                                         ^ @constant
                                           ^ @keyword.operator
                                              ^^^ @type
DELETE DATA { :a :name "b" } ;
^^^^^^ @keyword
DELETE WHERE { ?s ?p ?o } ;
       ^^^^^ @keyword
               ^ @variable
                ^ @variable
                   ^ @variable
                      ^ @variable
WITH :g
^^^^ @keyword
DELETE { ?s :age ?age }
             ^^^ @variable.other.member
                  ^^^ @variable
INSERT { ?s :years ?age }
             ^^^^^ @variable.other.member
USING NAMED :g
^^^^^ @keyword
      ^^^^^ @keyword
WHERE { ?s :age ?age }
