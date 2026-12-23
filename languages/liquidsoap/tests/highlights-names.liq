#!/usr/bin/liquidsoap
^^^^^^^^^^^^^^^^^^^^^ @comment.line
# the radio of a town
^ @comment.line
  ^^^ @comment.line
      ^^^^^ @comment.line
            ^^ @comment.line
               ^ @comment.line
                 ^^^^ @comment.line
#< old
^^ @comment.block
   ^^^ @comment.block
one >#
^^^ @comment.block
    ^^ @comment.block
%include "songs.liq"
^ @keyword.control.import
 ^^^^^^^ @keyword.control.import
         ^^^^^^^^^^^ @string.special.path
%include <base.liq>
         ^^^^^^^^^^ @string.special.path
open list
^^^^ @keyword.control.import
     ^^^^ @variable

# Plays a song.
  ^^^^^ @comment.line
          ^^^^^ @comment.line
def rec radio.play(~volume=0.5, ~id:name, ~kind=_, (first, second), {speed}, song) =
^^^ @keyword.function
    ^^^ @keyword
        ^^^^^ @variable
              ^^^^ @function
                   ^ @operator
                    ^^^^^^ @variable.parameter
                          ^ @operator
                           ^^^ @constant.numeric.float
                                 ^^ @variable.parameter
                                    ^^^^ @variable.parameter
                                           ^^^^ @variable.parameter
                                                ^ @variable.builtin
                                                    ^^^^^ @variable.parameter
                                                           ^^^^^^ @variable.parameter
                                                                     ^^^^^ @variable.parameter
                                                                             ^^^^ @variable.parameter
  gain = !volume * 2. + 3 mod 4 - 0x1F
  ^^^^ @variable
         ^ @operator
                 ^ @operator
                   ^^ @constant.numeric.float
                      ^ @operator
                        ^ @constant.numeric.integer
                          ^^^ @keyword.operator
                              ^ @constant.numeric.integer
                                ^ @operator
                                  ^^^^ @constant.numeric.integer
  def _ = ignore(name) end
          ^^^^^^ @function.builtin
                       ^^^ @keyword.function
  if gain >= 1. and not (song == null) or first != second then
  ^^ @keyword.control.conditional
          ^^ @operator
             ^^ @constant.numeric.float
                ^^^ @keyword.operator
                    ^^^ @keyword.operator
                              ^^ @operator
                                 ^^^^ @constant.builtin
                                       ^^ @keyword.operator
                                                ^^ @operator
                                                          ^^^^ @keyword.control.conditional
    log.info(label="radio", "Playing #{song.title}\n of #{string(id)}")
    ^^^ @variable
        ^^^^ @function.method
             ^^^^^ @variable.parameter
                   ^^^^^^^ @string
                            ^^^^^^^^ @string
                                     ^^ @punctuation.special
                                            ^^^^^ @variable.other.member
                                                 ^ @punctuation.special
                                                  ^^ @constant.character.escape
                                                     ^^ @string
                                                          ^^^^^^ @function.builtin
                                                                     ^ @string
  elsif 6h-9h or 20h then
  ^^^^^ @keyword.control.conditional
        ^^^^^ @constant.numeric
                 ^^^ @constant.numeric
    source.skip(song)
    ^^^^^^ @variable
           ^^^^ @function.method
  else
  ^^^^ @keyword.control.conditional
    print("nothing"); null
    ^^^^^ @function.builtin
          ^^^^^^^^^ @string
  end
  ^^^ @keyword.control.conditional
  list.iter(fun (x) -> print(x), [first, ...second])
       ^^^^ @function.method
            ^^^ @keyword.function
                 ^ @variable.parameter
                    ^^ @operator
                                         ^^^ @operator
                                            ^^^^^^ @variable
  gain
end

let replaces name = "town"
^^^ @keyword.storage.type
    ^^^^^^^^ @keyword
             ^^^^ @variable
                    ^^^^^^ @string
let json.parse[json5=true] ({port, host} : {port: int, host?: string}) = settings
    ^^^^ @keyword
        ^ @keyword
         ^^^^^ @keyword
               ^^^^^ @variable
                     ^^^^ @constant.builtin.boolean
                             ^^^^ @variable
                                   ^^^^ @variable
                                            ^^^^ @variable.other.member
                                                  ^^^ @type.builtin
                                                       ^^^^ @variable.other.member
                                                           ^ @operator
                                                              ^^^^^^ @type.builtin
                                                                         ^^^^^^^^ @variable
let eval code = "1"
    ^^^^ @keyword
         ^^^^ @variable
                ^^^ @string
let (left, right) = pair
     ^^^^ @variable
           ^^^^^ @variable
                    ^^^^ @variable
[head, ...rest] = songs
 ^^^^ @variable
          ^^^^ @variable
                  ^^^^^ @variable
{ title, artist = singer } = tags
  ^^^^^ @variable
         ^^^^^^ @variable.other.member
                  ^^^^^^ @variable
                             ^^^^ @variable
double = fun (x) -> x * 2
^^^^^^ @function
                        ^ @constant.numeric.integer
counter = ref(0)
^^^^^^^ @variable
          ^^^ @function.builtin
              ^ @constant.numeric.integer
counter := counter() + 1
        ^^ @operator
           ^^^^^^^ @function
                       ^ @constant.numeric.integer

for i = 0 to 10 do print(i) end
^^^ @keyword.control.repeat
    ^ @variable
          ^^ @keyword.control.repeat
             ^^ @constant.numeric.integer
                ^^ @keyword.control.repeat
                            ^^^ @keyword.control.repeat
while counter() < 5 do incr() end
^^^^^ @keyword.control.repeat
                ^ @operator
                  ^ @constant.numeric.integer
                       ^^^^ @function
for song = songs.iterator() do play(song) end
    ^^^^ @variable
                 ^^^^^^^^ @function.method

try
^^^ @keyword.control.exception
  request.resolve(uri)
  ^^^^^^^ @variable
          ^^^^^^^ @function.method
                  ^^^ @variable
catch error : [error.http, error.file] do
^^^^^ @keyword.control.exception
      ^^^^^ @variable
                     ^^^^ @variable.other.member
                                 ^^^^ @variable.other.member
                                       ^^ @keyword.control.exception
  log("#{error.kind}")
  ^^^ @function
               ^^^^ @variable.other.member
finally
^^^^^^^ @keyword.control.exception
  close()
  ^^^^^ @function
end
^^^ @keyword.control.exception

begin
^^^^^ @keyword
  tags["title"] ?? "none"
       ^^^^^^^ @string
                ^^ @operator
                   ^^^^^^ @string
end
^^^ @keyword

settings.port := 8000
                 ^^^^ @constant.numeric.integer
stream = {metadata = tags, on_end = {next()}, count = 1}
^^^^^^ @variable
          ^^^^^^^^ @variable.other.member
                           ^^^^^^ @variable.other.member
                                     ^^^^ @function
                                              ^^^^^ @variable.other.member
pattern = r/^[a-z]+$/g
^^^^^^^ @variable
          ^^ @string.regexp
            ^ @operator
              ^ @constant.character
                ^ @constant.character
                   ^ @operator
                    ^^ @string.regexp
output.icecast(%mp3(bitrate=128, stereo), %ffmpeg(format="ogg", %audio(codec="libopus")), host="localhost", stream)
^^^^^^ @variable
       ^^^^^^^ @function.method
               ^^^^ @constant.builtin
                    ^^^^^^^ @variable.parameter
                            ^^^ @constant.numeric.integer
                                 ^^^^^^ @variable.parameter
                                          ^^^^^^^ @constant.builtin
                                                  ^^^^^^ @variable.parameter
                                                         ^^^^^ @string
                                                                ^^^^^^ @constant.builtin
                                                                       ^^^^^ @variable.parameter
                                                                             ^^^^^^^^^ @string
                                                                                          ^^^^ @variable.parameter
                                                                                               ^^^^^^^^^^^ @string
s = (stream : source(audio=pcm(stereo), video=none))
^ @variable
            ^ @operator
              ^^^^^^ @type
                     ^^^^^ @variable.other.member
                           ^^^ @type
                               ^^^^^^ @variable
                                        ^^^^^ @variable.other.member
                                              ^^^^ @type
f = (double : (int, ~scale: float) -> [string] as json.object)
^ @variable
                     ^^^^^ @variable.parameter
                            ^^^^^ @type.builtin
                                               ^^ @keyword.operator
                                                  ^^^^ @type
                                                      ^ @type
                                                       ^^^^^^ @type
t = (pair : (int * string).{size: unit?})
^ @variable
                            ^^^^ @variable.other.member
                                  ^^^^ @type.builtin
title = tags?.title
item = gain > 2 ? first :: rest : []
^^^^ @variable
            ^ @operator
                  ^^^^^ @variable
                        ^^ @operator
%ifdef output.pulseaudio
^ @keyword.directive
 ^^^^^ @keyword.directive
              ^^^^^^^^^^ @variable.other.member
output.pulseaudio(fallible=true, s)
       ^^^^^^^^^^ @function.method
                  ^^^^^^^^ @variable.parameter
%else
 ^^^^ @keyword.directive
output.alsa(s)
       ^^^^ @function.method
%endif
 ^^^^^ @keyword.directive
%ifversion >= 2.2.0
 ^^^^^^^^^ @keyword.directive
              ^^^^^ @constant.numeric
blank()
^^^^^ @function
%endif
%ifencoder %mp3
 ^^^^^^^^^ @keyword.directive
def wrap(%argsof(output.file), s) = output.file(%argsof(output.file[!id]), s) end
    ^^^^ @function
          ^^^^^^ @keyword.directive
                               ^ @variable.parameter
                                           ^^^^ @function.method
                                                                     ^^ @variable
%endif
