module Main (main) where

import Gutil.Testing

main :: IO ()
main = runTests
  [ assertTrue "true is true" True
  , assertFalse "false is false" False
  , assertNothing "nothing is nothing" Nothing
  , assertNotNothing "just 5 is not nothing" (Just 5)
  , assertEquals "5 is equal to 5" 5 5
  , assertNotEquals "5 is not equal to 6" 5 6
  , assertNotEquals "6 is not equal to 5" 6 5
  ]
