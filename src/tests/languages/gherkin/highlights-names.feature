# language: en
  ^^^^^^^^ @keyword.directive
            ^^ @label
@tag @b
^^^^ @attribute
     ^^ @attribute
Feature: A
^^^^^^^ @keyword
       ^ @punctuation.delimiter
         ^ @markup.heading
  Description here

  # c
  ^^^ @comment.line
  Background:
  ^^^^^^^^^^ @keyword
    Given a "b" <c>
    ^^^^^^ @keyword.control
                ^^^ @variable.parameter

  @x
  Scenario Outline: D <a>
  ^^^^^^^^^^^^^^^^ @keyword
                    ^^^^^ @markup.heading
    Given x 1
      | a | b |
      ^ @punctuation.delimiter
        ^ @string
    And y
    ^^^^ @keyword.control
      """json
      ^^^ @string
         ^^^^ @label
      1
      """
    When z
    ^^^^^ @keyword.control
    Then w
    ^^^^^ @keyword.control
    But not
    ^^^^ @keyword.control
    * u
    ^^ @keyword.control

    Examples:
    ^^^^^^^^ @keyword
      | a |
        ^ @variable.parameter
      | 1 |
        ^ @string

  Rule: R
  ^^^^ @keyword
        ^ @markup.heading
    Example: e
    ^^^^^^^ @keyword
             ^ @markup.heading
      Given t
