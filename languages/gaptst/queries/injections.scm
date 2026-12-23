; From nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((gap_expression) @injection.content
  (#set! injection.language "gap"))

; gap> f( 1,
; > 2 );
(test_case
  [
    (input_line) @injection.content
    "> "
  ]+
  (#set! injection.language "gap"))
