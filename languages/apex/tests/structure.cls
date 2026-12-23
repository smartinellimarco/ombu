// a
^^^^ @comment.around
^^^^ @comment.inside
public class B {
^ @class.around +23
^ @definition.class +23
             ^ @name
               ^ @class.inside +23
               ^ @fold +23
    Integer c;
    ^^^^^^^^^^ @definition.field
            ^ @name
    enum D { E, F }
    ^^^^^^^^^^^^^^^ @class.around
    ^^^^^^^^^^^^^^^ @definition.enum
         ^ @name
           ^^^^^^^^ @class.inside
             ^ @definition.constant
             ^ @entry.inside
             ^ @name
             ^^ @entry.around
                ^ @definition.constant
                ^ @entry.around
                ^ @entry.inside
                ^ @name

    B(Integer c) {
    ^ @name
    ^ @definition.method +2
    ^ @function.around +2
      ^^^^^^^^^ @parameter.around
      ^^^^^^^^^ @parameter.inside
                 ^ @fold +2
                 ^ @function.inside +2
        this.c = c;
    }

    @isTest
    ^ @definition.method +8
    ^ @function.around +8
    ^ @test.around +8
    static void g(Integer h, Integer i) {
                ^ @name
                  ^^^^^^^^^ @parameter.inside
                  ^^^^^^^^^^ @parameter.around
                             ^^^^^^^^^ @parameter.around
                             ^^^^^^^^^ @parameter.inside
                                        ^ @fold +7
                                        ^ @function.inside +7
                                        ^ @test.inside +7
        List<Account> j = [
             ^^^^^^^ @parameter.around
             ^^^^^^^ @parameter.inside
                          ^ @fold +4
            SELECT Id, Name
                   ^^ @entry.inside
                   ^^^ @entry.around
                       ^^^^ @entry.around
                       ^^^^ @entry.inside
            FROM Account
            WHERE Id IN (SELECT AccountId FROM Contact)
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.inside
                                ^^^^^^^^^ @entry.around
                                ^^^^^^^^^ @entry.inside
        ];
        k(new Map<Integer, Integer>{ 1 => 2, 3 => 4 });
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @parameter.around
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @parameter.inside
                  ^^^^^^^ @parameter.inside
                  ^^^^^^^^ @parameter.around
                           ^^^^^^^ @parameter.around
                           ^^^^^^^ @parameter.inside
                                     ^^^^^^^ @entry.around
                                          ^ @entry.inside
                                             ^^^^^^ @entry.around
                                                  ^ @entry.inside
    }

    static testMethod void l() {}
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.method
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @test.around
                           ^ @name
                               ^^ @function.inside
                               ^^ @test.inside

    interface M {
    ^ @class.around +2
    ^ @definition.interface +2
              ^ @name
                ^ @class.inside +2
                ^ @fold +2
        void n();
        ^^^^^^^^^ @definition.method
        ^^^^^^^^^ @function.around
             ^ @name
    }
}
