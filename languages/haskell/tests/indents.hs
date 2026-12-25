module Ormolu.Config
  ( Config (..),
    defaultConfig,
  )
where

import Data.List
                ^ 0 eof
  ( a,
    b,
  )

data Config region
  = Config
          ^ 0 eof
      { cfgDebug :: !Bool,
        cfgRegion :: !region
      }
  | Other Int
             ^ 0 eof
  deriving (Eq, Show)

data Mode = Mode
                ^ 0 eof
  { a :: Int,
    b :: Int
  }

defaultConfig ::
  Config RegionIndices ->
  Int
defaultConfig a b =
  Config
        ^ 0 eof
    { cfgDebug = False,
      cfgRegion = a
    }

run :: (MonadIO m) => Text -> m Text
run path = do
  contents <- liftIO (read path)
  let x = 1
           ^ 2 eof
      y = 2
           ^ 6
  case contents of
    Just z -> do
      w
       ^ 6
    Nothing ->
      pure ()
             ^ 4
  if x
      ^ 2 eof
    then y
    else do
      z
       ^ 6
  forM_ xs $ \x -> do
    print x
           ^ 4
  foo a
       ^ 2 eof
    b
    ( \c ->
           ^ 6 eof
        d
    )
     ^ 4
  where
    q = 1
    r c
       ^ 4 eof
      | c = 1
             ^ 4 eof
      | otherwise =
          2

class Monad m => Foo m where
  foo :: a
  bar = 1

instance Foo IO where
  foo = 1

data B
  = -- | c
    A
  | -- | d
    N
  deriving (Eq)

area =
  a
   ^ 0 eof
    <> b
    <> f
        ^ 4 eof
      c
       ^ 6
  where
    s (Just x) = x
    s Nothing =
      let y = 1
          z = 2
      in y

xs =
  [ 1,
    2
  ]

ys = [
  1,
  2
  ]

t = if
  | a -> b
          ^ 0 eof
  | otherwise -> c
