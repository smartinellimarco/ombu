*** Settings ***
Library    A
...        b=c

*** Test Cases ***
D
    [Tags]    e
    F    g
    ...    h
    # i

    IF    $j
        K
    ELSE IF    $l
        # m
        N
    END

O    p    q
    WHILE    $r
        GROUP    S
            T
        END
    END

# u
V
    W

*** Keywords ***
X
    TRY
        Y
    FINALLY
        Z
    END
