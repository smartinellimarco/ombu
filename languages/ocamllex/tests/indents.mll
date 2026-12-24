{
open Parser
}

let digit = ['0'-'9']
let number =
  digit+
        ^ 0 eof
  ('.' digit*)?

rule token = parse
  | [' ' '\t']
    { token lexbuf }
  | number as n {
    if n = "" then
      raise Error;
    INT n
  }
   ^ 0 eof
  | "a"
  | "b"
       ^ 2 eof
    { let a = 1 in
      A a }

and other = parse
  "a" { () }

{
let read text = 1
}
