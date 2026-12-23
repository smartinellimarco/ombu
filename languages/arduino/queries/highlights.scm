; inherits: _c,_cpp
; From nvim-treesitter (Apache-2.0).

((identifier) @type.builtin
  (#any-of? @type.builtin "EEPROM" "Keyboard" "Mouse" "SPI" "Serial" "Serial1" "Serial2" "Serial3" "String" "Stream"
    "Wire"))

((type_identifier) @type.builtin
  (#any-of? @type.builtin "SPISettings" "Stream" "String" "boolean" "byte" "word"))

((identifier) @constant.builtin
  (#any-of? @constant.builtin "CHANGE" "DEC" "FALLING" "HEX" "HIGH" "INPUT" "INPUT_PULLDOWN" "INPUT_PULLUP"
    "LED_BUILTIN" "LOW" "LSBFIRST" "MSBFIRST" "OUTPUT" "RISING"))

; What the sketch calls and what calls the sketch

(function_declarator
  declarator: (identifier) @function.builtin
  (#any-of? @function.builtin "loop" "setup"))

(call_expression
  function: (primitive_type) @function.builtin)

(call_expression
  function: (identifier) @constructor
  (#any-of? @constructor "SPISettings" "String"))

((call_expression
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin
    "abs" "analogRead" "analogReadResolution" "analogReference" "analogWrite" "analogWriteResolution"
    "attachInterrupt" "bit" "bitClear" "bitRead" "bitSet" "bitWrite" "constrain" "cos" "delay"
    "delayMicroseconds" "detachInterrupt" "digitalPinToInterrupt" "digitalRead" "digitalWrite"
    "highByte" "interrupts" "isAlpha" "isAlphaNumeric" "isAscii" "isControl" "isDigit" "isGraph"
    "isHexadecimalDigit" "isLowerCase" "isPrintable" "isPunct" "isSpace" "isUpperCase" "isWhitespace"
    "loop" "lowByte" "map" "max" "micros" "millis" "min" "noInterrupts" "noTone" "pinMode" "pow"
    "pulseIn" "pulseInLong" "random" "randomSeed" "setup" "shiftIn" "shiftOut" "sin" "sq" "sqrt" "tan"
    "tone"))
