; <template name="row">, that others use with `is`
((element
  (start_tag
    (tag_name) @_tag
    (attribute
      (attribute_name) @_name
      (quoted_attribute_value
        (attribute_value) @name)))) @definition.function
  (#eq? @_tag "template")
  (#eq? @_name "name"))
