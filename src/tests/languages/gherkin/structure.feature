# a
^^^ @comment.around
^^^ @comment.inside
Feature: B
^ @class.around +3
^ @fold +3
^^^^^^^^^^ @definition.module
         ^ @name
  Scenario: c
  ^ @fold +2
  ^ @function.around +2
  ^ @function.inside +2
  ^ @test.around +2
  ^ @test.inside +2
  ^^^^^^^^^^^ @definition.function
            ^ @name
    Given d
      | e | f |
        ^ @entry.around
        ^ @entry.inside
            ^ @entry.around
            ^ @entry.inside
