#include <Wire.h>
^^^^^^^^ @keyword.control.import
         ^^^^^^^^ @string.special.path
const int LED = LED_BUILTIN;
^^^^^ @keyword.storage.modifier
      ^^^ @type.builtin
          ^^^ @constant
              ^ @operator
                ^^^^^^^^^^^ @constant.builtin
byte count = 0;
^^^^ @type.builtin
     ^^^^^ @variable
           ^ @operator
             ^ @constant.numeric.integer
String name = String("one");
^^^^^^ @type.builtin
       ^^^^ @variable
            ^ @operator
              ^^^^^^ @constructor
                     ^^^^^ @string
void setup() {
^^^^ @type.builtin
     ^^^^^ @function.builtin
  Serial.begin(9600);
  ^^^^^^ @type.builtin
         ^^^^^ @function.method
               ^^^^ @constant.numeric.integer
  pinMode(LED, OUTPUT);
  ^^^^^^^ @function.builtin
          ^^^ @constant
               ^^^^^^ @constant.builtin
  attachInterrupt(digitalPinToInterrupt(2), changed, RISING);
  ^^^^^^^^^^^^^^^ @function.builtin
                  ^^^^^^^^^^^^^^^^^^^^^ @function.builtin
                                        ^ @constant.numeric.integer
                                            ^^^^^^^ @variable
                                                     ^^^^^^ @constant.builtin
}
void loop() {
^^^^ @type.builtin
     ^^^^ @function.builtin
  digitalWrite(LED, HIGH);
  ^^^^^^^^^^^^ @function.builtin
               ^^^ @constant
                    ^^^^ @constant.builtin
  delay(500);
  ^^^^^ @function.builtin
        ^^^ @constant.numeric.integer
  int value = analogRead(A0);
  ^^^ @type.builtin
      ^^^^^ @variable
            ^ @operator
              ^^^^^^^^^^ @function.builtin
                         ^^ @constant
  if (value > 10) run(value);
  ^^ @keyword.control.conditional
      ^^^^^ @variable
            ^ @operator
              ^^ @constant.numeric.integer
                  ^^^ @function
                      ^^^^^ @variable
}
