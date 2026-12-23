; inherits: _css
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(js_comment) @comment.line

[
  "@plugin"
  "@import"
] @keyword.control.import

(import_options
  (plain_value) @keyword.storage.modifier)

"@scope" @keyword.directive

"to" @keyword

"when" @keyword.control.conditional

[
  (string_content)
  "'"
  "\""
] @string

(escaped_value
  "~" @string.special)

(javascript_value) @string.special

[
  "<"
  "<="
  ">="
  "=<"
  "=="
  "./"
  ">>>"
  "/deep/"
  "..."
  (merge_operator)
] @operator

(page_selector
  (class_name) @attribute)

(attribute_flag) @keyword.storage.modifier

; Variables

[
  (variable)
  (property_value)
] @variable

(lookup_expression
  (identifier) @variable.other.member)

(interpolation
  [
    "@{"
    "${"
    "}"
  ] @punctuation.special)

(parameters
  (argument
    .
    (variable) @variable.parameter))

(arguments
  (argument
    .
    (variable) @variable.parameter
    .
    ":"))

(parameters
  (argument
    (variable) @variable.parameter
    .
    "..."))

; Mixins

(mixin_name
  [
    (class_name)
    (id_name)
  ] @namespace)

(mixin_name
  [
    (class_name)
    (id_name)
  ] @function
  .)

(mixin_name
  "#" @punctuation.delimiter)

(mixin_statement
  .
  (variable) @function)

((pseudo_class_selector
  (class_name) @function.builtin)
  (#eq? @function.builtin "extend"))

((pseudo_class_selector
  (class_name) @_extend
  (arguments
    (descendant_selector
      (tag_name) @keyword.storage.modifier
      .)))
  (#eq? @_extend "extend")
  (#eq? @keyword.storage.modifier "all"))

; Functions of the language: https://lesscss.org/functions
((function_name) @function.builtin
  (#any-of? @function.builtin
    "abs" "acos" "alpha" "argb" "asin" "atan" "average" "blue" "boolean" "ceil" "color" "contrast"
    "convert" "cos" "darken" "data-uri" "default" "desaturate" "difference" "e" "each" "exclusion"
    "extract" "fade" "fadein" "fadeout" "floor" "get-unit" "green" "greyscale" "hardlight" "hsl"
    "hsla" "hsv" "hsva" "hsvhue" "hsvsaturation" "hsvvalue" "hue" "if" "image-height" "image-size"
    "image-width" "iscolor" "isdefined" "isem" "iskeyword" "isnumber" "ispercentage" "ispixel"
    "isruleset" "isstring" "isunit" "isurl" "length" "lighten" "lightness" "luma" "luminance" "max"
    "min" "mix" "mod" "multiply" "negation" "overlay" "percentage" "pi" "pow" "range" "red" "replace"
    "rgb" "rgba" "round" "saturate" "saturation" "screen" "shade" "sin" "softlight" "spin" "sqrt"
    "svg-gradient" "tan" "tint" "unit" "url" "%"))

; The keys of a map: https://lesscss.org/features/#maps-feature
((call_statement
  (call_expression
    (function_name) @keyword.control.repeat))
  (#eq? @keyword.control.repeat "each"))
