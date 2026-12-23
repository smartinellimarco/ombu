RUN a && \
    ^ @bash
  b
  ^ @bash
RUN <<EOF
ls -l
^^ @bash
cd x
^^ @bash
EOF
COPY <<EOF /a/b.py
import os
^^^^^^ @python
EOF
