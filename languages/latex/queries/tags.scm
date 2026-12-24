(part
  text: (curly_group
    (_)+ @name)) @definition.section

(chapter
  text: (curly_group
    (_)+ @name)) @definition.section

(section
  text: (curly_group
    (_)+ @name)) @definition.section

(subsection
  text: (curly_group
    (_)+ @name)) @definition.section

(subsubsection
  text: (curly_group
    (_)+ @name)) @definition.section

(paragraph
  text: (curly_group
    (_)+ @name)) @definition.section

(subparagraph
  text: (curly_group
    (_)+ @name)) @definition.section

[
  (let_command_definition
    declaration: (_) @name)
  (new_command_definition
    declaration: (curly_group_command_name
      (_) @name))
  (new_command_definition
    declaration: (command_name) @name)
  (old_command_definition
    declaration: (_) @name)
] @definition.function

(environment_definition
  name: (curly_group_text
    (_) @name)) @definition.class

(label_definition
  name: (curly_group_label
    (_) @name)) @definition.constant
