public class Search {
^^^^^^ @keyword.storage.modifier
       ^^^^^ @keyword.storage.type
             ^^^^^^ @type
    void run(String name) {
    ^^^^ @type.builtin
         ^^^ @function.method
             ^^^^^^ @type.builtin
                    ^^^^ @variable.parameter
        List<Account> all = [SELECT Id FROM Account WHERE Site = :name AND NOT Name LIKE 'x%' WITH USER_MODE];
        ^^^^ @type.builtin
            ^ @punctuation.bracket
             ^^^^^^^ @type
                    ^ @punctuation.bracket
                      ^^^ @variable
                          ^ @operator
                             ^^^^^^ @keyword
                                    ^^ @variable.other.member
                                       ^^^^ @keyword
                                                    ^^^^^ @keyword
                                                          ^^^^ @variable.other.member
                                                                 ^ @punctuation.special
                                                                       ^^^ @keyword.operator
                                                                           ^^^ @keyword.operator
                                                                               ^^^^ @variable.other.member
                                                                                    ^^^^ @keyword.operator
                                                                                         ^^^^ @string
                                                                                              ^^^^ @keyword
                                                                                                   ^^^^^^^^^ @keyword
        List<List<SObject>> found = [FIND :name RETURNING Account(Id WHERE NOT Site = null) WITH SYSTEM_MODE];
                  ^^^^^^^ @type.builtin
                            ^^^^^ @variable
                                     ^^^^ @keyword
                                                ^^^^^^^^^ @keyword
                                                                                      ^^^^ @constant.builtin
                                                                                                 ^^^^^^^^^^^ @keyword
    }
}
