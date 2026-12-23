FROM python AS base
^ @keyword

RUN pip install requests && \
^ @keyword
      ^ @function
          ^^^ @variable.parameter
  echo all done
  ^^^^ @function.builtin

FROM alpine
^ @keyword
# <- !@variable.parameter

RUN apk add openssh-client
^ @keyword
      ^ @function

CMD ["/usr/bin/sh"]
^ @keyword
# <- !@variable.parameter
