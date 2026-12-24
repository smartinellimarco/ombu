[
  (block_directive
    body: (block
      "{"
      .
      (_)* @class.inside
      "}"))
  (map_directive
    body: (map_block
      "{"
      .
      (_)* @class.inside
      "}"))
  (location_directive
    body: (block
      "{"
      .
      (_)* @class.inside
      "}"))
] @class.around

(lua_directive
  body: (lua_block
    (lua_code) @function.inside)) @function.around

(directive
  name: (_)
  .
  (_)* @entry.inside) @entry.around

(map_entry
  value: (_)* @entry.inside) @entry.around

(directive
  name: (_)
  [
    (address)
    (attribute)
    (number)
    (regex)
    (string)
    (variable)
    (word)
  ] @parameter.inside @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
