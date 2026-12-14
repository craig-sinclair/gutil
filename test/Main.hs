module Main (main) where

import Gutil.Testing

main :: IO ()
main = runTests
  [ assertTrue "true is true" True
  , assertFalse "false is false" False
  , assertNothing "nothing is nothing" Nothing
  , assertNotNothing "just 5 is not nothing" (Just (5 :: Int))
  , assertEquals "5 is equal to 5" (5 :: Int) 5
  , assertNotEquals "5 is not equal to 6" (5 :: Int) 6
  , assertNotEquals "6 is not equal to 5" (6 :: Int) 5
  , fails "assertTrue rejects False" "expected true" (assertTrue "" False)
  , fails "assertFalse rejects True" "expected false" (assertFalse "" True)
  , fails "assertNothing rejects Just" "expected nothing" (assertNothing "" (Just ()))
  , fails "assertNotNothing rejects Nothing" "expected not nothing"
      (assertNotNothing "" (Nothing :: Maybe ()))
  , fails "assertEquals shows both values" "expected 5, got 6"
      (assertEquals "" (5 :: Int) 6)
  , fails "assertNotEquals shows the value" "expected a value other than 5"
      (assertNotEquals "" (5 :: Int) 5)
  ]

-- Passes only if the given assertion fails for the expected reason.
fails :: String -> String -> Test -> Test
fails name reason test = assertEquals name (Left reason) (snd (testResult test))
