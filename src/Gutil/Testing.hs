module Gutil.Testing
  ( Test
  , assertTrue
  , assertFalse
  , assertNothing
  , assertNotNothing
  , assertEquals
  , assertNotEquals
  , runTests
  ) where

import Control.Monad (unless)
import System.Exit (exitFailure)

data Test = Test String (Either String())

assertTrue :: String -> Bool -> Test
assertTrue name x = Test name (if x then Right () else Left "expected true")

assertFalse :: String -> Bool -> Test
assertFalse name x = Test name (if x then Left "expected false" else Right ())

assertNothing :: String -> Maybe a -> Test
assertNothing name Nothing = Test name (Right ())
assertNothing name _ = Test name (Left "expected nothing")

assertNotNothing :: String -> Maybe a -> Test
assertNotNothing name Nothing = Test name (Left "expected not nothing")
assertNotNothing name _ = Test name (Right ())

assertEquals :: (Eq a) => String -> a -> a -> Test
assertEquals name x y = Test name (if x == y then Right () else Left "not equal")

assertNotEquals :: (Eq a) => String -> a -> a -> Test
assertNotEquals name x y = Test name (if x == y then Left "equal" else Right ())

report :: Test -> IO Bool
report (Test n (Right ())) = putStrLn ("PASS " ++ n) >> pure True
report (Test n (Left reason)) = putStrLn ("FAIL " ++ n ++ ": " ++ reason) >> pure False

runTests :: [Test] -> IO ()
runTests tests = do
  results <- mapM report tests
  unless (and results) exitFailure
