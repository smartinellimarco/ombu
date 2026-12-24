---- MODULE A ----
^ @class.around +9
^ @definition.module +9
^ @fold +9
            ^ @name
B ==
^ @name
^ @definition.function +3
^ @fold +3
^ @function.around +3
^ @class.inside +7
  /\ c
  ^ @function.inside +2
\*  /\ d
^^^^^^^^ @comment.around
^^^^^^^^ @comment.inside
  /\ e
\* f
^^^^ @comment.around
^^^^ @comment.inside
(*Defn*)G ==
^^^^^^^^ @comment.around
^^^^^^^^ @comment.inside
        ^ @name
        ^ @definition.function +2
        ^ @fold +2
        ^ @function.around +2
  /\ h
  ^ @function.inside +1
	/\ i
====
