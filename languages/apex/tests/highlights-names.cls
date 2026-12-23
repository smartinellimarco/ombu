/**
^^^ @comment.block.documentation
 * Keeps the invoices of an account.
 ^ @comment.block.documentation
   ^^^^^ @comment.block.documentation
         ^^^ @comment.block.documentation
             ^^^^^^^^ @comment.block.documentation
                      ^^ @comment.block.documentation
                         ^^ @comment.block.documentation
                            ^^^^^^^^ @comment.block.documentation
 */
 ^^ @comment.block.documentation
@RestResource(urlMapping='/invoices/*')
^^^^^^^^^^^^^ @attribute
              ^^^^^^^^^^ @variable.other.member
                        ^ @operator
                         ^^^^^^^^^^^^^ @string
global with sharing class InvoiceService extends Base implements Queueable, Database.Batchable<SObject> {
^^^^^^ @keyword.storage.modifier
       ^^^^ @keyword.storage.modifier
            ^^^^^^^ @keyword.storage.modifier
                    ^^^^^ @keyword.storage.type
                          ^^^^^^^^^^^^^^ @type
                                         ^^^^^^^ @keyword
                                                 ^^^^ @type
                                                      ^^^^^^^^^^ @keyword
                                                                 ^^^^^^^^^ @type
                                                                            ^^^^^^^^ @type
                                                                                     ^^^^^^^^^ @type
                                                                                              ^ @punctuation.bracket
                                                                                               ^^^^^^^ @type.builtin
                                                                                                      ^ @punctuation.bracket
    private static final Integer MAX_ROWS = 50;
    ^^^^^^^ @keyword.storage.modifier
            ^^^^^^ @keyword.storage.modifier
                   ^^^^^ @keyword.storage.modifier
                         ^^^^^^^ @type.builtin
                                 ^^^^^^^^ @constant
                                            ^^ @constant.numeric.integer
    public String title { get; private set; }
    ^^^^^^ @keyword.storage.modifier
           ^^^^^^ @type.builtin
                  ^^^^^ @variable.other.member
                          ^^^ @keyword.function
                                       ^^^ @keyword.function
    public Boolean isOpen { get { return title != null; } set; }
           ^^^^^^^ @type.builtin
                   ^^^^^^ @variable.other.member
                                  ^^^^^^ @keyword.control.return
                                               ^^ @operator
                                                  ^^^^ @constant.builtin
    transient List<Id> ids;
    ^^^^^^^^^ @keyword.storage.modifier
              ^^^^ @type.builtin
                   ^^ @type.builtin
                       ^^^ @variable.other.member

    public enum Status { DRAFT, SENT }
           ^^^^ @keyword.storage.type
                ^^^^^^ @type
                         ^^^^^ @type.enum.variant
                                ^^^^ @type.enum.variant

    public interface Payer {
           ^^^^^^^^^ @keyword.storage.type
                     ^^^^^ @type
        Decimal pay(Decimal amount);
        ^^^^^^^ @type.builtin
                ^^^ @function.method
                            ^^^^^^ @variable.parameter
    }

    static {
        System.debug('loaded');
        ^^^^^^ @type
               ^^^^^ @function.method
                     ^^^^^^^^ @string
    }

    // keeps the title
    ^^ @comment.line
       ^^^^^ @comment.line
             ^^^ @comment.line
                 ^^^^^ @comment.line
    public InvoiceService(String title) {
           ^^^^^^^^^^^^^^ @constructor
                                 ^^^^^ @variable.parameter
        super(title);
        ^^^^^ @variable.builtin
        this.title = title?.trim() ?? 'none';
        ^^^^ @variable.builtin
                            ^^^^ @function.method
                                   ^^ @operator
                                      ^^^^^^ @string
    }

    @TestVisible
    ^^^^^^^^^^^^ @attribute
    private virtual void send(List<Invoice__c> invoices, Status status) {
            ^^^^^^^ @keyword.storage.modifier
                    ^^^^ @type.builtin
                         ^^^^ @function.method
                                   ^^^^^^^^^^ @type
                                               ^^^^^^^^ @variable.parameter
                                                                ^^^^^^ @variable.parameter
        Map<Id, Account> byId = new Map<Id, Account>([SELECT Id, Name FROM Account WHERE Id IN :ids LIMIT :MAX_ROWS]);
        ^^^ @type.builtin
                ^^^^^^^ @type
                         ^^^^ @variable
                                ^^^ @keyword.operator
                                    ^^^ @constructor
                                                      ^^^^^^ @keyword
                                                             ^^ @variable.other.member
                                                                 ^^^^ @variable.other.member
                                                                      ^^^^ @keyword
                                                                                   ^^^^^ @keyword
                                                                                            ^^ @keyword.operator
                                                                                               ^ @punctuation.special
                                                                                                    ^^^^^ @keyword
        Account home = new Account(Name = title, NumberOfEmployees = 3);
                ^^^^ @variable
                           ^^^^^^^ @constructor
                                                 ^^^^^^^^^^^^^^^^^ @variable.other.member
                                                                     ^ @constant.numeric.integer
        Integer[] sizes = new Integer[]{ 1, 2L };
                  ^^^^^ @variable
                                         ^ @constant.numeric.integer
                                            ^^ @constant.numeric.integer
        Map<String, Integer> ages = new Map<String, Integer>{ 'a' => 1 };
                             ^^^^ @variable
                                                              ^^^ @string
                                                                  ^^ @operator
        Double rate = 1.5e3, half = .5;
        ^^^^^^ @type.builtin
               ^^^^ @variable
                      ^^^^^ @constant.numeric.float
                             ^^^^ @variable
                                    ^^ @constant.numeric.float
        for (Integer i = 0; i < invoices.size(); i++) {
        ^^^ @keyword.control.repeat
                     ^ @variable
                         ^ @constant.numeric.integer
                              ^ @operator
                                         ^^^^ @function.method
                                                  ^^ @operator
            if (invoices[i].Total__c >= rate && !isOpen || i <> 2) {
            ^^ @keyword.control.conditional
                            ^^^^^^^^ @variable.other.member
                                     ^^ @operator
                                             ^^ @operator
                                                ^ @operator
                                                        ^^ @operator
                                                             ^^ @operator
                                                                ^ @constant.numeric.integer
                continue;
                ^^^^^^^^ @keyword.control.repeat
            } else {
              ^^^^ @keyword.control.conditional
                break;
                ^^^^^ @keyword.control.repeat
            }
        }
        for (Invoice__c invoice : invoices) {
                        ^^^^^^^ @variable
                                ^ @keyword.control.repeat
            invoice.Total__c += (Decimal) rate * 2 - half / 4;
                             ^^ @operator
                                               ^ @operator
                                                   ^ @operator
                                                          ^ @operator
                                                            ^ @constant.numeric.integer
        }
        while (rate > 0) { rate -= 1; }
        ^^^^^ @keyword.control.repeat
                    ^ @operator
                                ^^ @operator
        do { rate--; } while (rate === 3);
        ^^ @keyword.control.repeat
                 ^^ @operator
                                   ^^^ @operator
        switch on status {
        ^^^^^^ @keyword.control.conditional
               ^^ @keyword.control.conditional
            when DRAFT, SENT { update invoices; }
            ^^^^ @keyword.control.conditional
                               ^^^^^^ @keyword
            when Contact person { person.LastName = ''; }
                 ^^^^^^^ @type
                         ^^^^^^ @variable
                                         ^^^^^^^^ @variable.other.member
                                                    ^^ @string
            when else { throw new InvoiceException('no'); }
                        ^^^^^ @keyword.control.exception
                                  ^^^^^^^^^^^^^^^^ @constructor
                                                   ^^^^ @string
        }
        try {
        ^^^ @keyword.control.exception
            insert as user home;
            ^^^^^^ @keyword
                   ^^ @keyword
                      ^^^^ @keyword
            upsert home Account.Slug__c;
            ^^^^^^ @keyword
                                ^^^^^^^ @variable.other.member
            merge home byId.values()[0];
            ^^^^^ @keyword
                            ^^^^^^ @function.method
        } catch (DmlException e) {
          ^^^^^ @keyword.control.exception
                 ^^^^^^^^^^^^ @type
                              ^ @variable.parameter
            return;
        } finally {
          ^^^^^^^ @keyword.control.exception
            Database.rollback(point);
                     ^^^^^^^^ @function.method
                              ^^^^^ @variable
        }
        Object found = home instanceof Account ? home.Name : null;
        ^^^^^^ @type.builtin
               ^^^^^ @variable
                            ^^^^^^^^^^ @keyword.operator
                                               ^ @operator
                                                           ^ @operator
        Integer bits = 1 << 2 >> 3 >>> 1 & 5 | 6 ^ ~7;
                ^^^^ @variable
                         ^^ @operator
                              ^^ @operator
                                   ^^^ @operator
                                         ^ @operator
                                           ^ @constant.numeric.integer
                                             ^ @operator
                                               ^ @constant.numeric.integer
                                                 ^ @operator
                                                   ^ @operator
                                                    ^ @constant.numeric.integer
        Type kind = InvoiceService.class;
        ^^^^ @type
             ^^^^ @variable
        String text = '''
               ^^^^ @variable
                      ^^^ @string
            many lines
            ^^^^ @string
                 ^^^^^ @string
        ''';
        List<List<SObject>> all = [FIND :title IN ALL FIELDS RETURNING Account(Id, Name), Contact];
                            ^^^ @variable
                                   ^^^^ @keyword
                                               ^^ @keyword
                                                  ^^^ @constant.builtin
                                                      ^^^^^^ @keyword
                                                             ^^^^^^^^^ @keyword
        Boolean isNew = true;
                ^^^^^ @variable
                        ^^^^ @constant.builtin.boolean
        if (Package.Version.Request > Package.Version.1.2) { }
            ^^^^^^^ @variable.builtin
                    ^^^^^^^ @variable.builtin
                            ^^^^^^^ @variable.builtin
                                                      ^^^ @constant.numeric.float
        List<Integer> odd = new List<Integer>{ 7 % 2 + 1 };
                      ^^^ @variable
                                ^^^^ @constructor
                                                 ^ @operator
                                                     ^ @operator
        boolean same = odd == sizes || odd !== sizes;
        ^^^^^^^ @type.builtin
                ^^^^ @variable
                           ^^ @operator
                                           ^^^ @operator
        java:com.acme.Tool tool = null;
        ^^^^ @keyword
            ^ @keyword
             ^^^ @type
                 ^^^^ @type
                      ^^^^ @type
                           ^^^^ @variable
    }

    class Box<T> {
          ^^^ @type
              ^ @type.parameter
        T held;
          ^^^^ @variable.other.member
        T take(T other) { return other; }
          ^^^^ @function.method
                 ^^^^^ @variable.parameter
    }

    @IsTest(SeeAllData=false)
    ^^^^^^^ @attribute
            ^^^^^^^^^^ @variable.other.member
                       ^^^^^ @constant.builtin.boolean
    static void sends() {
                ^^^^^ @function.method
        System.runAs(admin) {
        ^^^^^^ @function.builtin
              ^ @function.builtin
               ^^^^^ @function.builtin
                     ^^^^^ @variable
            System.assertEquals(1, [SELECT COUNT() FROM Account ALL ROWS], 'one');
                   ^^^^^^^^^^^^ @function.method
                                           ^^^^^ @function.builtin
                                                                ^^^ @keyword
                                                                    ^^^^ @keyword
                                                                           ^^^^^ @string
        }
    }
}
