int f() {
^ @fold +3
^ @function.around +3
    ^ @name
    ^^^ @definition.function
        ^ @function.inside +3
  goto end;
end:
}
