void setup() {
  Serial.begin(9600);
  while (!Serial) {
    delay(10);
  }
}

void loop() {
  if (digitalRead(2) == HIGH) {
    digitalWrite(13, LOW);
  } else {
    digitalWrite(13, HIGH);
  }
}
