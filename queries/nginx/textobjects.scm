(block_directive
  (block) @class.inside) @class.around

(lua_block_directive
  (lua_block) @function.inside) @function.around

(simple_directive
  name: (_)
  (param)+ @entry.inside) @entry.around

(param) @parameter.inside @parameter.around

(comment) @comment.inside

(comment)+ @comment.around
