class A
^ @class.around +6
^ @definition.class +6
^ @fold +6
      ^ @name
feature
^ @class.inside +4
^ @fold +4
	b (c: D; e: F)
 ^ @name
 ^ @definition.method +3
 ^ @function.around +3
    ^^^^ @parameter.inside
          ^^^^ @parameter.inside
		do
  ^ @function.inside +1
  ^ @fold +2
			g (c, e)
      ^ @parameter.inside
         ^ @parameter.inside
		end
end
