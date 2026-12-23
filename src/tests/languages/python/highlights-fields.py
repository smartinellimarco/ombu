class Fields:
    type: str
    ^^^^ @variable.other.member

    def __init__(self, type: str, fields: list[int]) -> None:
                 ^^^^ @variable.builtin
                       ^^^^ @variable.parameter
                                  ^^^^^^ @variable.parameter
                                               ^^^ @type.builtin
                                                        ^^^^ @constant.builtin
        self.fields = fields
             ^^^^^^ @variable.other.member
        self.type = type  # this cannot be highlighted correctly by Treesitter
             ^^^^ @variable.other.member
        self.__dunderfield__ = None
             ^^^^^^^^^^^^^^^ @variable.other.member
        self._FunKyFielD = 0
             ^^^^^^^^^^^ @variable.other.member
        self.NOT_A_FIELD = "IM NOT A FIELD"
             ^^^^^^^^^^^ @constant

Fields(type="schema", fields=[0, 1])
       ^^^^ @variable.parameter
                      ^^^^^^ @variable.parameter
