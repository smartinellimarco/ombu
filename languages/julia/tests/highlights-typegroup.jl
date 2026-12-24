typegroup
^^^^^^^^^ @keyword
    struct A
    ^^^^^^ @keyword.storage.type
           ^ @type
        b::B
        ^ @variable.other.member
         ^^ @operator
           ^ @type
    end
    ^^^ @keyword.storage.type
    struct B
    ^^^^^^ @keyword.storage.type
           ^ @type
        a::A
        ^ @variable.other.member
         ^^ @operator
           ^ @type
    end
    ^^^ @keyword.storage.type
end
^^^ @keyword
