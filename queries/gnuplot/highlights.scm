; From nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @variable.builtin
  (#match? @variable.builtin "^(GPVAL_|MOUSE_|FIT_|ARG)[a-zA-Z0-9_]+$"))

((identifier) @variable.builtin
  (#any-of? @variable.builtin "GNUTERM" "GridDistance" "VoxelDistance"))

; What stats leaves
((identifier) @variable.builtin
  (#match? @variable.builtin "^\\w+_((mean|stddev|skewness|kurtosis)(_err)?(_x|_y)?|(min|max|sdd|adev|median|sum(sq)?|(lo|up)_quartile)(_x|_y)?|(slope|intercept)(_err)?|size(_x|_y)|column(s|_header)|records|headers|outofrange|invalid|blank|blocks|correlation|sumxy)$"
))

((identifier) @constant.builtin
  (#any-of? @constant.builtin "Inf" "NaN" "pi"))

(datablock) @variable

[
  (datablock_end)
  (datablock_start)
] @label

(macro) @function.macro

; Functions
(function
  name: (identifier) @function)

((function
  name: (identifier) @function.builtin)
  (#any-of? @function.builtin "Ai"
    "BesselH1" "BesselH2" "BesselI" "BesselJ" "BesselK" "BesselY" "Bi" "EllipticE" "EllipticK" "EllipticPi"
    "FresnelC" "FresnelS" "LambertW" "SynchrotronF" "VP" "VP_fwhm" "abs" "acos" "acosh" "airy" "arg" "asin"
    "asinh" "atan" "atan2" "atanh" "besi0" "besi1" "besin" "besj0" "besj1" "besjn" "besy0" "besy1" "besyn"
    "cbrt" "cdawson" "ceil" "cerf" "column" "columnhead" "conj" "cos" "cosh" "erf" "erfc" "erfi" "exists"
    "exp" "expint" "faddeeva" "floor" "gamma" "gprintf" "hsv2rgb" "ibeta" "igamma" "imag" "index" "int"
    "inverf" "invibeta" "invigamma" "invnorm" "join" "lgamma" "lnGamma" "log" "log10" "norm" "palette"
    "rand" "real" "rgbcolor" "round" "sgn" "sin" "sinh" "split" "sprintf" "sqrt" "strcol" "strftime"
    "stringcolumn" "strlen" "strptime" "strstrt" "substr" "system" "tan" "tanh" "time" "timecolumn"
    "tm_hour" "tm_mday" "tm_min" "tm_mon" "tm_sec" "tm_wday" "tm_week" "tm_yday" "tm_year" "trim" "uigamma"
    "valid" "value" "voigt" "voxel" "weekdate_cdc" "weekdate_iso" "word" "words" "zeta"))

(def_func
  (function
    name: (identifier) @function
    parameters: (parameter_list
      (identifier) @variable.parameter)))

(columnheader) @function.builtin

; What a command takes, and the words that has for a value
[
  "Phong"
  "above"
  "angle"
  "append"
  "arg"
  "array"
  "axes_opts"
  "axis"
  "base"
  "begin"
  "beginning"
  "below"
  "between"
  "big"
  "binary"
  "c2c"
  "cen"
  "center"
  "changes"
  "clip1in"
  "clip4in"
  "closed"
  "columnheaders"
  "comma"
  "commentschars"
  "corners2color"
  "datablocks"
  "default"
  "dt"
  "dx"
  "dy"
  "empty"
  "end"
  "endian"
  "errors"
  "expand"
  "fc"
  "filetype"
  "flipx"
  "flipy"
  "flipz"
  "format"
  "frac"
  "fs"
  "full"
  "functions"
  "head"
  "interpolate"
  "label"
  "layout"
  "lc"
  "lef"
  "length"
  "level"
  "little"
  "long"
  "lt"
  "map"
  "margins"
  "mask"
  "matrix"
  "message"
  "middle"
  "missing"
  "model"
  "mouse"
  "name"
  "noautoscale"
  "nonuniform"
  "numbers"
  "offset"
  "opt"
  "origin"
  "palette"
  "pattern"
  "pdp"
  "pixels"
  "point"
  "pop"
  "position"
  "prefix"
  "primary"
  "ps"
  "pt"
  "push"
  "quiet"
  "range"
  "record"
  "restore"
  "retrace"
  "rgbcolor"
  "rig"
  "rot_x"
  "rot_z"
  "rotate"
  "rowheaders"
  "sa"
  "scale"
  "scanorder"
  "sharpen"
  "skip"
  "spacing"
  "sparse"
  "spec2"
  "specular"
  "status"
  "swab"
  "swap"
  "tab"
  "tc"
  "tics"
  "title"
  "transpose"
  "trim"
  "units"
  "unitweights"
  "variables"
  "volatile"
  "whiskerbars"
  "whitespace"
  "zsort"
] @variable.other.member

"attr" @variable.other.member

[
  (hull)
  (key)
  (plot_style)
  "flag"
  "mod"
  "variable"
  "inverse"
  "sample"
  "CMY"
  "HSV"
  "RGB"
  "animate"
  "back"
  "background"
  "bgnd"
  "black"
  "clip"
  "color"
  "coord"
  "degrees"
  "depthorder"
  "filled"
  "front"
  "input"
  "keyentry"
  "monochrome"
  "newhistogram"
  "newspiderplot"
  "nobackground"
  "nofilled"
  "pi"
  "plt_st"
  "separator"
  "size"
  "solid"
  "st_opt"
  "transparent"
  "units_opt"
  "viridis"
  "zclip"
] @constant.builtin

(binary_options
  filetype: (identifier) @constant.builtin)

; Commands
[
  "cmd"
  "kw_fn"
] @keyword

(cmd_bare) @keyword

((cmd_bare) @keyword.control.repeat
  (#any-of? @keyword.control.repeat "break" "continue"))

((cmd_bare) @keyword.control.return
  (#any-of? @keyword.control.return "exit" "quit"))

(cmd_load
  "cmd" @keyword.control.import)

"kw_cond" @keyword.control.conditional

[
  "do"
  "for"
  "in"
  "while"
] @keyword.control.repeat

(def_array
  "array" @keyword.storage.type)

; Literals
(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "^[^xX]*[.eE]"))

"NaN" @constant.builtin

(string_literal) @string

(cmd_load
  (string_literal) @string.special.path)

(escape_sequence) @constant.character.escape

(format_specifier) @string.special

[
  (command_substitution)
  (shell_command)
] @string.special

(comment) @comment.line

; Signs
[
  (operator)
  (ternary_op)
  "<<"
  "="
] @operator

(keyword_op) @keyword.operator

(range_block
  "*" @constant.builtin)

[
  ","
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
