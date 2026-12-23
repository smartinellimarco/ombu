# a
^ @comment.around +1
^^^ @comment.inside
# b
^^^ @comment.inside
module M
^ @class.around +14
^ @definition.module +14
^ @fold +14
       ^ @name
  class A
  ^ @class.around +12
  ^ @class.inside +12
  ^ @definition.class +12
  ^ @fold +12
        ^ @name
    X = 1
    ^ @name
    ^ @class.inside +10
    ^^^^^ @definition.constant

    def f(a, b)
    ^ @definition.method +4
    ^ @fold +4
    ^ @function.around +4
        ^ @name
          ^ @parameter.inside
          ^^ @parameter.around
             ^ @parameter.around
             ^ @parameter.inside
      [1, 2].each do |c|
      ^ @function.inside +2
       ^ @entry.inside
       ^^ @entry.around
          ^ @entry.around
          ^ @entry.inside
                  ^ @fold +2
                  ^ @function.around +2
                      ^ @parameter.around
                      ^ @parameter.inside
        g(c)
        ^^^^ @function.inside
          ^ @parameter.around
          ^ @parameter.inside
      end
    end

    def self.g
    ^ @definition.method +2
    ^ @fold +2
    ^ @function.around +2
             ^ @name
      { a: 1 }
      ^^^^^^^^ @function.inside
        ^^^^ @entry.around
           ^ @entry.inside
    end
  end
end

it "x" do
^ @test.around +2
   ^^^ @parameter.around
   ^^^ @parameter.inside
       ^ @fold +2
       ^ @function.around +2
  y
  ^ @function.inside
  ^ @test.inside
end
