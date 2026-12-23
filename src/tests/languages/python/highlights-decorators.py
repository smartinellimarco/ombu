from dataclasses import dataclass


@dataclass
 ^^^^^^^^^ @function
class Data:
    _foo: str

    @property
    ^ @function
     ^^^^^^^^ @function
    def foo(self) -> str:
        return self._foo


@pytest.mark.filterwarnings("ignore::DeprecationWarning")
 ^^^^^^ @variable
        ^^^^ @variable.other.member
             ^^^^^^^^^^^^^^ @function.method
def test_func():
    pass

