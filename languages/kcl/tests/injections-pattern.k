schema A:
^^^^^^^^^ @kcl_lang
    check:
    ^^^^^^ @kcl_lang
        matchPattern(b, ^(\+|-)?[0-9]+$)
        ^^^^^^^^^^^^^^^^ @kcl_lang
                        ^^^^^^^^^^^^^^^ @regex
                                       ^ @kcl_lang
        c ^ d
        ^^^^^ @kcl_lang
