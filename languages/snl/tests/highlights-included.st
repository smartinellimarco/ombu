string x;
^^^^^^ @type.builtin
       ^ @variable
assign x to "x";
^^^^^^ @keyword
       ^ @variable
         ^^ @keyword
            ^^^ @string

entry {
^^^^^ @keyword.storage.type
    a();
    ^ @function
}

ss b {
^^ @keyword.storage.type
   ^ @type
    state c {
    ^^^^^ @keyword.storage.type
          ^ @label
        when () {
        ^^^^ @keyword.control.conditional
        } exit
          ^^^^ @keyword.control
    }
}
