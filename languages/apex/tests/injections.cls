// TODO
   ^^^^ @comment
/**
 * @return a
   ^^^^^^^ @javadoc
 */
public class A {
    void a() {
        Database.query('SELECT Id FROM Account');
                        ^^^^^^ @soql
        Database.getQueryLocator('SELECT Id FROM Account');
                                  ^^^^^^ @soql
        Search.query('FIND {a}');
                      ^^^^ @sosl
        Pattern.compile('[a-z]+');
                         ^^^^^^ @regex
    }
}
