a = [
    # below
    1,
    [ # after
        2,
        [
            # below
            3
        ]
    ]
]

c = [[[ # after
    3
]]]

d = {
    # below
    'a': [ # after
        2, 3
    ],
    'c': (
        # below
        [1, 2, 3],
        [ # after
            2,
            4
        ], {
            # below
            6,
            8
        }
    )
}

e = (1, 2, # after
     3, 4,
     5, 6
     )
