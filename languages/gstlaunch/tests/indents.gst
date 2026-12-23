filesrc location=a ! decodebin
bin. (
  latency=200
  audiotestsrc ! fakesink
)
bin. (
      ^ 2 eof
  fakesrc
)
