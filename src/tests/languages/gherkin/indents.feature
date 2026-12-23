@a
Feature: A
  Background:
    Given b

  @c
  Scenario Outline: d
    Given e
      | f |
      | 1 |
    When g
    Then h

    Examples:
      | i |
      | 2 |

  Rule: j
    Example: k
      Given l
