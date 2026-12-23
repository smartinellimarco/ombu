SRC_URI:append:class-native = " file://a.patch \
^^^^^^^ @variable
        ^^^^^^ @keyword.storage.modifier
               ^^^^^^^^^^^^ @keyword.storage.modifier
                            ^ @operator
                              ^^^^^^^^^^^^^^^^^^ @string
    ${@bb.utils.contains('X', 'y', {}, "z", d)} \
       ^^ @variable
          ^^^^^ @variable.other.member
                ^^^^^^^^ @function.method
                         ^^^ @string
                              ^^^ @string
                                       ^^^ @string
                                            ^ @variable
                                                ^ @string
    a "quoted" word"
    ^^^^^^^^^^^^^^^^ @string
A[depends] ?= '${B}/${C_${D}:task-e} $x'
^ @variable
  ^^^^^^^ @attribute
           ^^ @operator
              ^ @string
                 ^ @variable
                   ^ @string
                      ^^ @variable
                          ^ @variable
                             ^^^^^^ @keyword.storage.modifier
                                     ^^^ @string
FILES:libstdc++ =. "${libdir}/*"
^^^^^ @variable
      ^^^^^^^^^ @keyword.storage.modifier
                ^^ @operator
                   ^ @string
                      ^^^^^^ @variable
                             ^^^ @string
INHIBIT = True
^^^^^^^ @variable
        ^ @operator
          ^^^^ @constant.builtin.boolean
PREFERRED_PROVIDER_virtual/kernel ??= ""
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @variable
                                  ^^^ @operator
                                      ^^ @string
include_all conf/multiconfig/${BB}.conf
^^^^^^^^^^^ @keyword.control.import
            ^^^^^^^^^^^^^^^^^ @string.special.path
                               ^^ @variable
                                  ^^^^^ @string.special.path
inherit_defer ${@a(d)} native
^^^^^^^^^^^^^ @keyword.control.import
                 ^ @function
                   ^ @variable
                       ^^^^^^ @namespace
unset F[g]
^^^^^ @keyword
      ^ @variable
        ^ @attribute
addpylib ${LAYERDIR}/lib oeqa
^^^^^^^^ @keyword.control.import
           ^^^^^^^^ @variable
                    ^^^^ @string.special.path
                         ^^^^ @namespace
addfragments conf/fragments OE_FRAGMENTS OE_META OE_BUILTIN
^^^^^^^^^^^^ @keyword.control.import
             ^^^^^^^^^^^^^^ @string.special.path
                            ^^^^^^^^^^^^ @variable
                                         ^^^^^^^ @variable
                                                 ^^^^^^^^^^ @variable
deltask do_a do_b
^^^^^^^ @keyword
        ^^^^ @function
             ^^^^ @function
addhandler h
^^^^^^^^^^ @keyword
           ^ @function
export PATH
^^^^^^ @keyword.storage.modifier
       ^^^^ @variable

pkg_postinst:${PN}() {
^^^^^^^^^^^^ @function
               ^^ @variable
    if ${@bb.utils.contains('A', 'b', 'true', 'false', d)}; then
    ^^ @keyword.control.conditional
         ^ @variable.builtin
          ^^ @variable
             ^^^^^ @variable.other.member
                   ^^^^^^^^ @function.method
                            ^^^ @string
                                 ^^^ @string
                                      ^^^^^^ @string
                                              ^^^^^^^ @string
                                                       ^ @variable
                                                            ^^^^ @keyword.control.conditional
        cat <<EOF > ${D}${sysconfdir}/a
        ^^^ @function
            ^^ @operator
              ^^^ @label
                  ^ @operator
                      ^ @constant
                          ^^^^^^^^^^ @variable
                                     ^^ @string
}x ${VIRTUAL-RUNTIME_init}
^^^ @string
     ^^^^^^^ @constant
             ^^^^^^^^^^^^ @string
EOF
^^^ @label
    fi
    ^^ @keyword.control.conditional
}

fakeroot python ${PN}_x:append () {
^^^^^^^^ @keyword.storage.modifier
         ^^^^^^ @keyword.function
                  ^^ @variable
                     ^^ @function
                        ^^^^^^ @keyword.storage.modifier
    if d.getVar("A") == {}:
    ^^ @keyword.control.conditional
       ^ @variable
         ^^^^^^ @function.method
                ^^^ @string
                     ^^ @operator
        return
        ^^^^^^ @keyword.control.return
}

python () {
^^^^^^ @keyword.function
}

def a(b, c=":"):
^^^ @keyword.function
    ^ @function
      ^ @variable.parameter
         ^ @variable.parameter
          ^ @operator
           ^^^ @string
    if b:
    ^^ @keyword.control.conditional
       ^ @variable.parameter
        return c
        ^^^^^^ @keyword.control.return
               ^ @variable.parameter

# margin
^^^^^^^^ @comment.line
    return 1
    ^^^^^^ @keyword.control.return
           ^ @constant.numeric.integer
B = "1"
^ @variable
  ^ @operator
    ^^^ @string
