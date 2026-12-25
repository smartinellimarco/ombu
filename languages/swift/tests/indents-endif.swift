func a() {
  #if B
  c()
#if D
  e()
#elseif F
  g()
#endif
  #else
  h()
  #endif
}
