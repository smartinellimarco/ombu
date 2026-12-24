// TODO
^^^^^^^ @comment
#define X(%1) \
^^^^^^^^^^^^^^^ @sourcepawn
  if (%1) { return; }
  ^^^^^^^^^^^^^^^^^^^ @sourcepawn
#if X
^^^^^ @sourcepawn
void a() {
^^^^^^^^^^ @sourcepawn
#else
^^^^^ @sourcepawn
void b() {
^^^^^^^^^^ @sourcepawn
#endif
^^^^^^ @sourcepawn
}
^ @sourcepawn
