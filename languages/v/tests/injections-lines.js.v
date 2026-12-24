#function a(b) {
  ^^^^^^^^ @javascript
#return b
  ^^^^^^ @javascript
#}

fn c() {
	#if (d) {
   ^^ @javascript
	e()
	#}
}
