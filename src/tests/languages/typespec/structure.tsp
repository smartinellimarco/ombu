model A {
^ @class.around +3
^ @definition.struct +3
      ^ @name
        ^ @class.inside +3
        ^ @fold +3
  b: string;
  ^^^^^^^^^ @entry.around
     ^^^^^^ @entry.inside
  c: D;
  ^^^^ @entry.around
     ^ @entry.inside
}
op e(f: string, g: string): void;
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.function
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
   ^ @name
     ^^^^^^^^^ @parameter.inside
     ^^^^^^^^^^ @parameter.around
                ^^^^^^^^^ @parameter.around
                ^^^^^^^^^ @parameter.inside
