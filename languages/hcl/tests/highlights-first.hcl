"client" "meta" {
^^^^^^^^ @string
         ^^^^^^ @string
  "e0" = "baz"
  ^^^^ @string
       ^ @operator
         ^^^^^ @string
  driver.allowlist = "docker"
  ^^^^^^ @variable.other.member
         ^^^^^^^^^ @variable.other.member
                   ^ @operator
                     ^^^^^^^^ @string
  segments { rack = "R2", zone = "us" }
  ^^^^^^^^ @type
             ^^^^ @variable.other.member
                  ^ @operator
                    ^^^^ @string
                          ^^^^ @variable.other.member
                               ^ @operator
                                 ^^^^ @string
  mounts = [
  ^^^^^^ @variable.other.member
         ^ @operator
    {
      type = volume
      ^^^^ @variable.other.member
           ^ @operator
             ^^^^^^ @variable
      options {
      ^^^^^^^ @type
        copy = true
        ^^^^ @variable.other.member
             ^ @operator
               ^^^^ @constant.builtin.boolean
      }
    },
  ]
}
