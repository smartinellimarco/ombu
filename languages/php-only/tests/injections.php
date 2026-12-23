// TODO
^^^^^^^ @comment
/** @param int $a the one */
^^^^^^^^^^^^^^^^^^ @phpdoc
                  ^^^^^^^^ @markdown_inline
                          ^^ @phpdoc
function f($a) { sprintf('%d', $a); fprintf($out, "%s", $a); }
^^^^^^^^^^^^^^^^^^^^^^^^^^ @php_only
                          ^^ @printf
                            ^^^^^^^^^^^^^^^^^^^^^^^ @php_only
                                                   ^^ @printf
                                                     ^^^^^^^^^ @php_only
