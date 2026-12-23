#define PIN 13
^^^^^^^^^^^^^^ @definition.constant
        ^^^ @name

void setup() {
^ @fold +2
^ @function.around +2
     ^^^^^ @name
     ^^^^^^^ @definition.function
             ^ @function.inside +2
  pinMode(PIN, OUTPUT);
          ^^^ @parameter.inside
          ^^^^ @parameter.around
               ^^^^^^ @parameter.around
               ^^^^^^ @parameter.inside
}

class Led {
^ @class.around +2
^ @definition.class +2
^ @fold +2
      ^^^ @name
          ^ @class.inside +2
  int pin;
};
