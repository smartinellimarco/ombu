# Docstrings according to PEP 257 (https://peps.python.org/pep-0257/)
^ @comment.line

"""Module docstring assigned to `__doc__`..."""
^ @comment.block.documentation
"""
... with an addtional docstring, not part of `__doc__`.
"""
^ @string

"""
Some random docstring in the middle if nowhere...
"""
^ @string
"""
... also with not one ...
"""
^ @string
"""
... but two addtional docstrings.
"""
^ @string

oneline_string_assignment = "not detected as docstring"
                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^ @string
#                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^ !@string.documentation
"""Module attribute docstring."""
^ @string

multiline_string_assignment = """
                              also not detected as docstring
                              """
                              ^^^ @string
#                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ !@string.documentation

looks_like_implicit_string_concatenation = "abc"
                                           ^^^^^ @string
"def"
^ @string

single_line_implicit_string_concatenation = "abc" "def"
                                            ^^^^^ @string
                                                  ^^^^^ @string
#                                                 ^^^^^ !@string.documentation 

multiline_implicit_string_concatenation = (
    "not "
    ^ @string
    # <- !@string.documentation
    "detected "
    ^ @string
    # <- !@string.documentation
    "as docstring, "
    ^ @string
    # <- !@string.documentation
    "either."
    ^ @string
    # <- !@string.documentation
)


class A:
    """
    Class docstring, assigned to `__doc__`.
    """
    ^ @comment.block.documentation

    """
    Some random docstring again, ...
    """
    ^ @string
    """
    ... with an "additional" docstring. Again.
    """
    ^ @string

    foo = "class attribute"
          ^^^^^^^^^^^^^^^^^ @string
    #     ^^^^^^^^^^^^^^^^^ !@string.documentation
    """
    Class attribute docstring, but an attribute 
    does not have a `__doc__` attribute itself.
    """
    ^ @string

    bar: int
    """Class attribute docstring, type annotation only."""
    ^ @string

    baz: str = "type annotated class attribute"
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @string
    #          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ !@string.documentation
    """Class attribute docstring, type annotation and assignment."""
    ^ @string

    def __init__(self):
        """Method docstring."""
        ^ @comment.block.documentation

        self.quux = "instance attribute"
                    ^^^^^^^^^^^^^^^^^^^^ @string
        #           ^^^^^^^^^^^^^^^^^^^^ !@string.documentation
        """Instance attribute docstring."""
        ^ @string


def f(x):
    """Function docstring."""
    ^ @comment.block.documentation
    """Addtional function docstring."""
    ^ @string
    return x**2


f.a = 1
"""Function attribute docstring."""
^ @string


"Random docstring with single quotes - legal, but far off standard and confusing."
^ @string
