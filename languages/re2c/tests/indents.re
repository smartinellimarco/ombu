int next(char *at) {
    int size = 0;
    /*!re2c
        re2c:api = [
            "a",
            "b"
        ];
        word =
            [a-z]+
            | [0-9]+;

        word {
            if (size) {
                return 1;
            }
            size += 1;
        }
        "a"
        {
            size = 2;
        }
        * { return 0; }
    */
}
