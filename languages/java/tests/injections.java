class A {
^^^^^^^^^ @java
  Pattern a = Pattern.compile("^a+");
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @java
                               ^^^ @regex
                                  ^^^ @java
  // TODO
  ^^^^^^^ @comment
}
^ @java
/** The {@code a}. */
^^^ @javadoc
    ^^^^ @html
        ^^^^^^^^^ @javadoc
                 ^^ @html
                   ^^ @javadoc
class F { void f() { String.format("%d", 1); "%s".formatted(2); } }
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @java
                                              ^^ @printf
                                                ^^^^^^^^^^^^^^^^^^^ @java
/// The {@code a} of 23
^^^ @javadoc
    ^^^^ @markdown_inline
        ^^^^^^^^^ @javadoc
                  ^^^^^ @markdown_inline
class G {}
^^^^^^^^^^ @java
class H { Pattern a = Pattern.compile("\\(\"\n"); }
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @java
                                        ^^ @regex
                                          ^ @java
                                           ^ @regex
                                            ^^^^^^^ @java
