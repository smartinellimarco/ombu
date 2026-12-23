// TODO
^^^^^^^ @comment
def a = ~/b+/
^^^^^^^^^^ @groovy
          ^^ @regex
            ^ @groovy
a.replaceAll('c+', '')
^^^^^^^^^^^^^^ @groovy
              ^^ @regex
                ^^^^^^ @groovy
sh 'echo a'
^^^^ @groovy
    ^^^^^^ @bash
          ^ @groovy
sh "echo $b"
^^^^ @groovy
    ^^^^^ @bash
         ^^^ @groovy
sh(script: 'echo c', returnStdout: true)
^^^^^^^^^^^^ @groovy
            ^^^^^^ @bash
                  ^^^^^^^^^^^^^^^^^^^^^^ @groovy
powershell 'Write-Host d'
^^^^^^^^^^^^ @groovy
            ^^^^^^^^^^^^ @powershell
                        ^ @groovy
/** The {@code a}. */
^^^ @javadoc
    ^^^^ @html
        ^^^^^^^^^ @javadoc
                 ^^ @html
                   ^^ @javadoc
int a
^^^^^ @groovy
