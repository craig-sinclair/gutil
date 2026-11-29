module Gutil.Testing
  ( assertTrue
  , assertFalse
  ) where

assertTrue :: Bool -> Bool
assertTrue x = if x then True else False

assertFalse :: Bool -> Bool
assertFalse x = if x then False else True

