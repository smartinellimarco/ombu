; inherits: _html
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (directive)
  (directive_end)
  (directive_start)
] @keyword.directive

([
  (directive)
  (directive_end)
  (directive_start)
] @keyword.control.conditional
  (#match? @keyword.control.conditional "^@(if|elseif|else|endif|unless|endunless|isset|endisset|empty|endempty|auth|endauth|guest|endguest|switch|case|default|endswitch|can|elsecan|endcan|cannot|endcannot|env|endenv|production|endproduction)$"
))

([
  (directive)
  (directive_end)
  (directive_start)
] @keyword.control.repeat
  (#match? @keyword.control.repeat "^@(for|endfor|foreach|endforeach|forelse|endforelse|while|endwhile|break|continue)$"
))

([
  (directive)
  (directive_end)
  (directive_start)
] @keyword.control.import
  (#match? @keyword.control.import "^@(extends|include|includeIf|includeWhen|includeUnless|includeFirst|each|use|component|endcomponent|inject)$"
))

[
  (php_end_tag)
  (php_tag)
] @keyword.directive

[
  "!!}"
  "{!!"
  "{{"
  "}}"
] @punctuation.special

[
  "("
  ")"
] @punctuation.bracket

"," @punctuation.delimiter
