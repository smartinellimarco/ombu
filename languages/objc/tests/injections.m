#import "a.h"
^^^^^^^^^^^^^ @objc
// TODO: one
^^^^^^^^^^^^ @comment
/* FIXME: two */
^^^^^^^^^^^^^^^^ @comment
#define LOG(x) NSLog(@"%@", x)
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @objc

int main(void) { return 0; }
^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @objc
