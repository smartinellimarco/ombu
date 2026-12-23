/* What a user is */
^^^^^^^^^^^^^^^^^^^^ @comment.block
type User {
^^^^ @keyword.storage.type
     ^^^^ @type
  name : String using "user_name",
  ^^^^ @variable.other.member
         ^^^^^^ @type
                ^^^^^ @keyword
                      ^^^^^^^^^^^ @string
  tags : Array(String)
  ^^^^ @variable.other.member
         ^^^^^ @type
               ^^^^^^ @type
}

type Status(error) {
^^^^ @keyword.storage.type
     ^^^^^^ @type
            ^^^^^ @type.parameter
  Loading
  ^^^^^^^ @type.enum.variant
  Failed(reason: error)
  ^^^^^^ @type.enum.variant
         ^^^^^^ @variable.other.member
                 ^^^^^ @type.parameter
}

async component Main {
^^^^^ @keyword.storage.modifier
      ^^^^^^^^^ @keyword.storage.type
                ^^^^ @type
  connect Session exposing { user as current, LIMIT }
  ^^^^^^^ @keyword.control.import
          ^^^^^^^ @type
                  ^^^^^^^^ @keyword.control.import
                             ^^^^ @variable.other.member
                                  ^^ @keyword.operator
                                     ^^^^^^^ @variable
                                              ^^^^^ @constant
  use Provider.Mouse { moves: move } when { current != "" }
  ^^^ @keyword.control.import
      ^^^^^^^^ @type
               ^^^^^ @type
                       ^^^^^ @variable.other.member
                              ^^^^ @variable
                                     ^^^^ @keyword.control.conditional
                                            ^^^^^^^ @variable
                                                    ^^ @operator
                                                       ^^ @string

  property children : Array(Html) = []
  ^^^^^^^^ @keyword.storage
           ^^^^^^^^ @variable.other.member
                      ^^^^^ @type
                            ^^^^ @type
                                  ^ @operator
  state open : Bool = false
  ^^^^^ @keyword.storage
        ^^^^ @variable.other.member
               ^^^^ @type
                    ^ @operator
                      ^^^^^ @constant.builtin.boolean
  const SIZE = 1.5
  ^^^^^ @keyword.storage
        ^^^^ @constant
             ^ @operator
               ^^^ @constant.numeric.float
  get total : Number { Array.size(children) }
  ^^^ @keyword.storage
      ^^^^^ @variable.other.member
              ^^^^^^ @type
                       ^^^^^ @namespace
                             ^^^^ @function
                                  ^^^^^^^^ @variable

  style root (wide : Bool) {
  ^^^^^ @keyword.storage.type
        ^^^^ @label
              ^^^^ @variable.parameter
                     ^^^^ @type
    --gap: 1px;
    ^^^^^ @variable
           ^ @constant.numeric
            ^^ @type.builtin
    color: #FF0000 !important;
    ^^^^^ @variable.other.member
           ^^^^^^^ @constant.numeric
                   ^^^^^^^^^^ @keyword.storage.modifier
    width: calc(100% - #{SIZE}px);
    ^^^^^ @variable.other.member
           ^^^^ @function.builtin
                ^^^ @constant.numeric
                   ^ @type.builtin
                         ^^^^ @constant
                              ^^ @constant.builtin

    &:hover, .a {
    ^^^^^^^ @tag
             ^^ @tag
      font: 'Fira Code', serif;
      ^^^^ @variable.other.member
            ^^^^^^^^^^^ @string
                         ^^^^^ @constant.builtin
    }

    @media (max-width: 30em) {
    ^^^^^^ @keyword.directive
           ^^^^^^^^^^^^^^^^^^ @string
      margin: 0;
      ^^^^^^ @variable.other.member
              ^ @constant.numeric
    }

    if (wide) {
    ^^ @keyword.control.conditional
        ^^^^ @variable.parameter
      padding: 1em;
      ^^^^^^^ @variable.other.member
               ^ @constant.numeric
                ^^ @type.builtin
    }
  }

  fun toggle (event : Html.Event, by : Number = 1) : Promise(Void) {
  ^^^ @keyword.function
      ^^^^^^ @function
              ^^^^^ @variable.parameter
                      ^^^^ @type
                           ^^^^^ @type
                                  ^^ @variable.parameter
                                       ^^^^^^ @type
                                              ^ @operator
                                                ^ @constant.numeric.integer
                                                     ^^^^^^^ @type
                                                             ^^^^ @type
    let {first, _} = {by ** 2, -by}
    ^^^ @keyword.storage
         ^^^^^ @variable
                ^ @comment
                   ^ @operator
                      ^^ @variable.parameter
                         ^^ @operator
                            ^ @constant.numeric.integer
                               ^ @operator
                                ^^ @variable.parameter
    let Maybe.Just(item) = children[0] or return next { open: !open }
    ^^^ @keyword.storage
        ^^^^^ @type
              ^^^^ @type.enum.variant
                   ^^^^ @variable
                         ^ @operator
                           ^^^^^^^^ @variable
                                    ^ @constant.numeric.integer
                                       ^^ @keyword.operator
                                          ^^^^^^ @keyword.control.return
                                                 ^^^^ @keyword
                                                        ^^^^ @variable.other.member
                                                              ^ @operator
                                                               ^^^^ @variable

    if (first < 2 && open || by >= 3) {
    ^^ @keyword.control.conditional
        ^^^^^ @variable
              ^ @operator
                ^ @constant.numeric.integer
                  ^^ @operator
                     ^^^^ @variable
                          ^^ @operator
                             ^^ @variable.parameter
                                ^^ @operator
                                   ^ @constant.numeric.integer
      await Dom.focus(item)
      ^^^^^ @keyword
            ^^^ @namespace
                ^^^^^ @function
                      ^^^^ @variable
    } else {
      ^^^^ @keyword.control.conditional
      emit first |> Number.toString
      ^^^^ @keyword
           ^^^^^ @variable
                 ^^ @operator
                    ^^^^^^ @namespace
                           ^^^^^^^^ @function
    }

    case (status) {
    ^^^^ @keyword.control.conditional
          ^^^^^^ @variable
      [head, ...rest] => { user | name: head }
       ^^^^ @variable
             ^^^ @operator
                ^^^^ @variable
                      ^^ @operator
                           ^^^^ @variable
                                ^ @operator
                                  ^^^^ @variable.other.member
                                        ^^^^ @variable
      Status.Failed(reason) | Loading => `#{reason}.at(#{%app%})` as String
      ^^^^^^ @type
             ^^^^^^ @type.enum.variant
                    ^^^^^^ @variable
                            ^ @operator
                              ^^^^^^^ @type.enum.variant
                                      ^^ @operator
                                         ^ @string
                                            ^^^^^^ @variable
                                                   ^^^^ @string
                                                         ^^^^^ @variable.builtin
                                                               ^^ @string
                                                                  ^^ @keyword.operator
                                                                     ^^^^^^ @type
      => :errors.none
      ^^ @operator
         ^^^^^^^^^^^^ @string.special.symbol
    }

    for (key, value of { "a" => 1 } of String => Number) {
    ^^^ @keyword.control.repeat
         ^^^ @variable
              ^^^^^ @variable
                    ^^ @keyword.control.repeat
                         ^^^ @string
                             ^^ @operator
                                ^ @constant.numeric.integer
                                    ^^ @keyword.operator
                                       ^^^^^^ @type
                                              ^^ @operator
                                                 ^^^^^^ @type
      dbg! .name(User)
      ^^^^ @keyword
            ^^^^ @variable.other.member
                 ^^^^ @type
    } when { /^a+$/gi != value }
      ^^^^ @keyword.control.conditional
             ^^ @operator
               ^ @string.regexp
                ^^^ @operator
                   ^^ @constant.character
                      ^^ @operator
                         ^^^^^ @variable

    (x : String) : Bool { true }
     ^ @variable.parameter
         ^^^^^^ @type
                   ^^^^ @type
                          ^^^^ @constant.builtin.boolean
    decode @asset(./a.json) as User
    ^^^^^^ @keyword
           ^^^^^^ @function.builtin
                  ^^^^^^^^ @string.special.path
                            ^^ @keyword.operator
                               ^^^^ @type
  }

  fun render : Html {
  ^^^ @keyword.function
      ^^^^^^ @function
               ^^^^ @type
    <div::root(true) as base class="a #{total} \n" onClick={toggle}>
     ^^^ @tag
          ^^^^ @label
               ^^^^ @constant.builtin.boolean
                     ^^ @keyword.operator
                        ^^^^ @variable
                             ^^^^^ @attribute
                                  ^ @operator
                                   ^^^ @string
                                        ^^^^^ @variable
                                               ^^ @constant.character.escape
                                                 ^ @string
                                                   ^^^^^^^ @attribute
                                                          ^ @operator
                                                            ^^^^^^ @variable
      <Ui.Button size={2}/>
       ^^ @constructor
          ^^^^^^ @constructor
                 ^^^^ @attribute
                     ^ @operator
                       ^ @constant.numeric.integer
      <>current.name</>
        ^^^^^^^ @variable
                ^^^^ @variable.other.member
      <<~HTML
      ^^^ @operator
         ^^^^ @label
        <b>#{total}</b>
         ^ @tag
             ^^^^^ @variable
                     ^ @tag
      HTML
      ^^^^ @label
    </div>
      ^^^ @tag
  }
}

routes {
^^^^^^ @keyword.storage.type
  * { Main.go(@HOST) }
  ^ @string.special.path
      ^^^^ @namespace
           ^^ @function
              ^^^^^ @constant.builtin
  /users/:id (id : String) await { Main.load(id) }
  ^^^^^^^^^^ @string.special.path
              ^^ @variable.parameter
                   ^^^^^^ @type
                           ^^^^^ @keyword
                                   ^^^^ @namespace
                                        ^^^^ @function
                                             ^^ @variable.parameter
}

locale en { errors: { none: "None" } }
^^^^^^ @keyword.storage.type
       ^^ @label
            ^^^^^^ @variable.other.member
                      ^^^^ @variable.other.member
                            ^^^^^^ @string

suite "User" {
^^^^^ @keyword.storage.type
      ^^^^^^ @string
  test "has a name" { User.empty() == "" }
  ^^^^ @keyword.storage.type
       ^^^^^^^^^^^^ @string
                      ^^^^ @namespace
                           ^^^^^ @function
                                   ^^ @operator
                                      ^^ @string
}
