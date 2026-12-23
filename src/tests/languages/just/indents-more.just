set shell := [
    "bash",
    "-c",
]

build target:
    cargo build
    cargo test
#                                       ^ 4
