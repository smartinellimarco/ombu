filesrc location=a.mp4 num-buffers=-1 ! qtdemux name=demux
^^^^^^^ @type
        ^^^^^^^^ @variable.other.member
                ^ @operator
                 ^^^^^ @string.special.path
                       ^^^^^^^^^^^ @variable.other.member
                                   ^^ @constant.numeric.integer
                                      ^ @operator
                                        ^^^^^^^ @type
                                                ^^^^ @variable.other.member
                                                     ^^^^^ @variable
demux.video_0 ! queue ! video/x-raw,format=(string)NV12,framerate=30/1;video/x-h264 ! mux.sink_0
     ^ @punctuation.delimiter
      ^^^^^^^ @variable.other.member
                ^^^^^ @type
                        ^^^^^^^^^^^ @string.special
                                   ^ @punctuation.delimiter
                                    ^^^^^^ @variable.other.member
                                           ^^^^^^^^^^^^ @string
                                                        ^^^^^^^^^ @variable.other.member
                                                                  ^^^^ @string
                                                                      ^ @punctuation.delimiter
                                                                       ^^^^^^^^^^^^ @string.special
                                                                                      ^^^ @variable
                                                                                          ^^^^^^ @variable.other.member
demux.audio_0,audio_1 ! volume volume=0.5 mute=TRUE ! mux.sink
      ^^^^^^^ @variable.other.member
              ^^^^^^^ @variable.other.member
                        ^^^^^^ @type
                               ^^^^^^ @variable.other.member
                                      ^^^ @constant.numeric.float
                                          ^^^^ @variable.other.member
                                               ^^^^ @constant.builtin.boolean
                                                          ^^^^ @variable.other.member
bin. ( latency=200 videotestsrc ! autovideosink text="a b" )
^^^ @type
     ^ @punctuation.bracket
       ^^^^^^^ @variable.other.member
               ^^^ @constant.numeric.integer
                   ^^^^^^^^^^^^ @type
                                  ^^^^^^^^^^^^^ @type
                                                ^^^^ @variable.other.member
                                                     ^^^^^ @string
                                                           ^ @punctuation.bracket
playbin uri=https://a.b/c
^^^^^^^ @type
        ^^^ @variable.other.member
            ^^^^^^^^^^^^^ @string.special.url
.src ! fakesink
 ^^^ @variable.other.member
       ^^^^^^^^ @type
