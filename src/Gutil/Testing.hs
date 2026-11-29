module Gutil.Testing
  ( Test
  , assertTrue
  , assertFalse
  , runTests
  ) where

import Control.Monad (unless)
import System.Exit (exitFailure)

data Test = Test String (Either String())

assertTrue :: String -> Bool -> Test
assertTrue name x = Test name (if x then Right () else Left "expected true")

assertFalse :: String -> Bool -> Test
assertFalse name x = Test name (if x then Left "expected false" else Right ())

runTests :: [Test] -> IO ()
runTests tests = do
  results <- mapM report tests
  unless (and results) exitFailure
  where
    report (Test n (Right ())) = putStrLn ("PASS " ++ n) >> pure True
    report (Test n (Left reason)) = putStrLn ("FAIL " ++ n ++ ": " ++ reason) >> pure False

