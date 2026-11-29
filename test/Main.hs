module Main (main) where

import Gutil.Testing

main :: IO ()
main = runTests
  [ assertTrue "true is true" True
  , assertFalse "false is false" False
  , assertNothing "nothing is nothing" Nothing
  , assertNotNothing "maybe 5 is not nothing" (Just 5)
  ]
