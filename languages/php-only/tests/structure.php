function a($b) {
^ @definition.function +2
^ @fold +2
^ @function.around +2
         ^ @name
           ^^ @parameter.around
           ^^ @parameter.inside
               ^ @fold +2
               ^ @function.inside +2
    return $b;
}
