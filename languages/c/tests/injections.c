// TODO
^^^^^^^ @comment
#define A(x) do { x; } while (0)
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @c
/** \brief A `b` one. */
^^^^^^^^^^^^^^^^^^^^^^^^ @doxygen
int g(void) { printf("%d", 1); fprintf(out, "%s", a); snprintf(a, 2, "%5d", 3); }
^^^^^^^^^^^^^^^^^^^^^^ @c
                      ^^ @printf
                        ^^^^^^^^^^^^^^^^^^^^^ @c
                                             ^^ @printf
                                               ^^^^^^^^^^^^^^^^^^^^^^^ @c
                                                                      ^^^ @printf
                                                                         ^^^^^^^^ @c
/// \return a
^^^^^^^^^^^^^ @doxygen
