/* a */
^^^^^^^ @comment.around
^^^^^^^ @comment.inside
b = 1;
^ @name
^^^^^ @definition.variable
^^^^^ @entry.around
    ^ @entry.inside
SECTIONS
^ @fold +3
{
  .c : { *(.d) }
  ^^ @name
  ^^^^^^^^^^^^^^ @class.around
  ^^^^^^^^^^^^^^ @definition.module
         ^^^^^ @class.inside
}
