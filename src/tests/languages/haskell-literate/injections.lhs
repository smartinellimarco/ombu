Prose

> main :: IO ()
  ^^^^ @haskell
> main = do
>   print 1
    ^^^^^ @haskell
          ^ @haskell

\begin{code}
f :: Int
     ^^^ @haskell
f = g
    ^ @haskell
  where g = 2
            ^ @haskell
\end{code}
