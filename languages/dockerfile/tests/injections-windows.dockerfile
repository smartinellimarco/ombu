# escape=`
^^^^^^^^^^ @comment
FROM a
^^^^^^ @dockerfile
RUN powershell -Command `
^^^^ @dockerfile
    ^^^^^^^^^^^^^^^^^^^^ @powershell
                        ^ @dockerfile
    $a = 'x'; `
    ^^^^^^^^^^ @powershell
              ^ @dockerfile
    exit 1
    ^^^^^^ @powershell
RUN dir C:\
^^^^ @dockerfile
    ^^^^^^^ @batch
SHELL ["pwsh", "-Command"]
^^^^^^^^^^^^^^^^^^^^^^^^^^ @dockerfile
RUN Write-Host 'a'; `
^^^^ @dockerfile
    ^^^^^^^^^^^^^^^^ @powershell
                    ^ @dockerfile
    # note
    ^^^^^^ @comment
    exit 1
    ^^^^^^ @powershell
