@a
Feature: A
  Background:
    Given b

  @c
  Scenario Outline: d
    Given e
           ^ 4 eof
      | f |
           ^ 4 eof
      | 1 |
    When g
    Then h

    Examples:
      | i |
      | 2 |

  Rule: j
    Example: k
      Given l
