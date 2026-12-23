# a
^^^ @comment.around
^^^ @comment.inside
class B
^ @class.around +4
^ @definition.class +4
^ @fold +4
      ^ @name
  def c(d, e)
  ^ @class.inside +2
  ^ @definition.function +2
  ^ @fold +2
  ^ @function.around +2
      ^ @name
        ^ @parameter.inside
        ^^ @parameter.around
           ^ @parameter.around
           ^ @parameter.inside
    f(d) { |g| g }
    ^^^^^^^^^^^^^^ @function.inside
      ^ @parameter.around
      ^ @parameter.inside
         ^^^^^^^^^ @function.around
            ^ @parameter.around
            ^ @parameter.inside
               ^ @function.inside
  end
end

h = [1, 2]
     ^ @entry.inside
     ^^ @entry.around
        ^ @entry.around
        ^ @entry.inside
