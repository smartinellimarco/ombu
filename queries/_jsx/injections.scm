; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; <style jsx>{`...`}</style>
((jsx_element
  open_tag: (jsx_opening_element
    name: (identifier) @_name)
  (jsx_expression
    (template_string
      [
          (string_fragment) @injection.content
          (template_substitution)
        ]+)))
  (#eq? @_name "style")
  (#set! injection.language "css"))
