target "a" {
^ @class.around +2
^ @definition.struct +2
^ @fold +2
       ^^^ @name
  b = "c"
  ^^^^^^^ @class.inside
  ^^^^^^^ @entry.around
      ^^^ @entry.inside
}
variable "d" {
^ @class.around +2
^ @definition.struct +2
^ @fold +2
         ^^^ @name
  default = "e"
  ^^^^^^^^^^^^^ @class.inside
  ^^^^^^^^^^^^^ @entry.around
            ^^^ @entry.inside
}
