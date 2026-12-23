{-# LANGUAGE QuasiQuotes #-}
   ^ @keyword.directive

{-| Main module -}
    ^ @comment.block.documentation
module Main 
   ^ @keyword.storage.type
        ^ @namespace
  ( main
      ^ @function
  ) where
      ^ @keyword

import Prelude hiding (show)
   ^ @keyword.control.import
         ^ @namespace
                 ^ @keyword
                         ^ @function
import Data.Map (fromList)
         ^ @namespace
import qualified Data.Map as Map
                   ^ @namespace
                              ^ @namespace
import qualified Chronos
                   ^ @namespace
import qualified Chronos as C
                   ^ @namespace
                            ^ @namespace
import FooMod (BarTy (barField))
                         ^ @variable.other.member

x = mempty { field = 5 }
              ^ @variable.other.member

data ADT
   ^ @keyword.storage.type
  = A Int
    ^ @type.enum.variant
       ^ @type.builtin
  | B
    ^ @type.enum.variant
  deriving (Eq, Show)
     ^ @keyword
            ^ @type
                  ^ @type
mkA x = A x
          ^ @variable
mkAQualified x = SomeModule.A x
                              ^ @variable

class Ord a => PartialOrd a
       ^ @type
          ^ @type.parameter
                   ^ @type
                          ^ @type.parameter

instance Ord ADT where
         ^ @type
             ^ @type

newtype Rec
   ^ @keyword.storage.type
        ^ @type
  = Rec
     ^ @type.enum.variant
    { field :: Double
    ^ @punctuation.bracket
       ^ @variable.other.member
                 ^ @type.builtin
    }
    ^ @punctuation.bracket
    deriving Eq
              ^ @type
recordWildCard Rec { field } = field
                       ^ @variable.other.member
recordDotSyntax rec = rec.field
                           ^ @variable.other.member


main :: IO ()
   ^ @variable
     ^ @operator
        ^ @type.builtin
           ^ @punctuation.bracket
main = undefined
   ^ @variable
         ^ @keyword.control.exception

someFunc0 :: Int -> Int
                 ^ @operator
someFunc0 x = someFunc1 x
          ^ @variable.parameter
               ^ @function
  where
     ^ @keyword
    someFunc1 _ = 5
       ^ @function
                  ^ @constant.numeric.integer
scopedTypeParam (x :: Int) = someFunc x
                 ^ @variable
                      ^ @type.builtin
scopedTypeParam (Just x :: Int) = someFunc x
                 ^ @type.enum.variant
                      ^ @variable
                            ^ @type.builtin
scopedTypeParam (f :: Int -> Int) = someFunc x
                 ^ @variable

someInfix :: Integral a => a -> Double
               ^ @type
                      ^ @type.parameter
                         ^ @operator
                           ^ @type.parameter
                                 ^ @type.builtin
someInfix x = fromIntegral x `myAdd` floatVal
                   ^ @function
                           ^ @variable
                                ^ @function
                                       ^ @variable
  where
    myAdd :: Num a => a -> a
       ^ @function
    myAdd x y = x + y
                ^ @variable
                    ^ @variable
    floatVal :: Double
       ^ @variable
    floatVal = 5.5
       ^ @variable
               ^ @constant.numeric.float
    intVal :: Int
       ^ @variable
    intVal = getInt 5
       ^ @variable
    boolVal :: Bool
       ^ @variable
    boolVal = bool False True $ 1 + 2 == 3
       ^ @variable
    refVal = boolVal
       ^ @variable
    namespacedRecord = NS.Rec { field = bar }
       ^ @variable
    record = Rec { field = bar }
       ^ @variable
    constructorRef = A
       ^ @variable
    isInt :: Either Double Int -> Bool
       ^ @function
    isInt eith@Left{} = False
           ^ @variable
    isInt eith@(Left x) = False
       ^ @function
                     ^ @variable
    isInt (Left x) = False
                ^ @variable
    isInt (Right _) = True
       ^ @function

someIOaction :: IO ()
   ^ @variable
anotherIOaction :: IO ()
anotherIOaction = do
   ^ @variable
                  ^ @keyword
  foo <- SomeModule.someFun <$> getArgs
   ^ @variable
               ^ @namespace
                      ^ @function
                             ^ @operator
  _ <- someFunc0 =<< someIOAction
           ^ @function
  let bar = SomeModule.doSomething $ "a" "b"
       ^ @variable
               ^ @namespace
                           ^ @function
                                   ^ @operator
      func x y = x + y - 7
       ^ @function
           ^ @variable.parameter
                 ^ @variable
                     ^ @variable
      gunc x y = func x $ y + 7
                      ^ @variable
                          ^ @variable
      valueFromList = HashSet.fromList []
         ^ @variable
  when foo $ putStrLn $ T.showt =<< bar
    ^ @function
        ^ @variable
               ^ @function
                           ^ @function

  pure $ func 1 2
     ^ @function
           ^ @function

intVal :: Int
intVal = 5
   ^ @variable

intFun :: Int -> Int
intFun = 5
   ^ @variable

undefinedFun :: Int -> Int
undefinedFun = undefined
   ^ @variable

mbInt :: Maybe Int
   ^ @variable
mbInt = Just 5
   ^ @variable

tupleVal :: (a, b)
   ^ @variable
tupleVal = (1, "x")
   ^ @variable

listVal :: [a]
   ^ @variable
listVal = [1, 2]
   ^ @variable
   ^ @variable
condVal = if otherwise
   ^ @variable
            then False
            else True

getLambda x = \y -> x `SomeModule.someInfix` y
               ^ @variable.parameter
                         ^ @namespace
                                     ^ @function
lambdaTyped = \(y :: Int) -> x
                ^ @variable
lambdaPattern = \(Just x) -> x
                       ^ @variable
lambdaPatternTyped = \(Just x :: Int) -> x
                            ^ @variable

isVowel = (`elem` "AEIOU")
             ^ @function
isVowelQualified = (`SomeModule.elem` "AEIOU")
                         ^ @namespace
                                 ^ @function

hasVowels = ("AEIOU" `elem`)
                      ^ @function
hasVowelsQualified = ("AEIOU" `SomeModule.elem`)
                               ^ @namespace
                                          ^ @function

quasiQuotedString = [qq|Some string|]
   ^ @variable
                      ^ @function.macro
                         ^ @string
quasiQuotedString2 = [SomeModule.qq|Some string|]
                           ^ @namespace
                                 ^ @function.macro

composition f g = f . g
                  ^ @variable
                      ^ @variable
qualifiedComposition = SomeModule.f . SomeModule.g
                                  ^ @function
                                                 ^ @function
takeMVarOrThrow = evaluate <=< takeMVar
                     ^ @function
                                 ^ @function
modifyMVarOrThrow v f = modifyMVar v $ f >=> evaluate
                                   ^ @variable
                                       ^ @variable
                                              ^ @function
assertNonEmpty xs = xs `shouldSatisfy` not . null
                    ^ @variable
                                        ^ @function
                                               ^ @function
appliedComposition f g var = (f . g) var
                              ^ @variable
                                  ^ @variable
appliedComposition f g var = (NS.f . NS.g) var
                                 ^ @function
                                        ^ @function
param1 |*| param2 = Qu $ param1 * param2
   ^ @variable.parameter
            ^ @variable.parameter
(param1 :: Int) |*| (param2 :: Int) = Qu $ param1 * param2
   ^ @variable
                      ^ @variable
(Qu a) |/| (SomeModule.Qu b) = a / b
    ^ @variable
                          ^ @variable
(Qu a :: Int) |/| (SomeModule.Qu b :: Int) = a / b
    ^ @variable
                                 ^ @variable
(Qu a, b, c :: Int) |/| x = undefined
    ^ @variable
       ^ @variable
          ^ @variable
[Qu a, b, c :: Int] >< x = undefined
    ^ @variable
       ^ @variable
          ^ @variable
listParam [a, b :: Int, Just c] = undefined
           ^ @variable
              ^ @variable
                             ^ @variable
tupleParam (a :: Int, b, Just c) = undefined
            ^ @variable
                      ^ @variable
                              ^ @variable
listLambda = \[a, a :: Int, Just c] -> undefined
               ^ @variable
                  ^ @variable
                                 ^ @variable
tupleLambda = \(a, b :: Int, Just c) -> undefined
                ^ @variable
                   ^ @variable
nestedDestructure (Left (Just a)) = undefined
                              ^ @variable
typeApplication x y = someFun @ty x y
                                  ^ @variable
                                    ^ @variable
encrypt key pass = encrypt (defaultOAEPParams SHA1) key pass
                                                    ^ @variable
                                                         ^ @variable
recordUpdate x y rec = someFun rec {field = 5} (x, x) y
                                                ^ @variable
                                                      ^ @variable
viewPattern (func -> var) = 5
              ^ @function
                      ^ @variable
g (func :: a -> b) x = func y
     ^ @variable
     ^ @variable
lambdaAlias :: LambdaAlias
lambdaAlias _ _ _ = undefined
     ^ @function
spec :: Spec
spec = describe "test ns" $ it "test case" pending
   ^ @variable

composed = f . g
   ^ @function
