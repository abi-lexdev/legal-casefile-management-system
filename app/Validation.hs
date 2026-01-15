-- | Validation.hs
--   Centralised input validation logic.
--   Demonstrates polymorphism and higher-order functions.

module Validation where

import Data.Char

-- | Generic validated prompt.
--   Polymorphic predicate allows reuse for all fields.
promptValidated :: String -> (String -> Bool) -> IO String
promptValidated message validator = do
  putStr message
  input <- getLine
  if input == "c"
     then cancel
     else if null input || not (validator input)
          then do
            putStrLn "Invalid input detected. Please enter valid characters only:"
            promptValidated message validator
          else return input

-- | Cancellation handler shared across the system.
cancel :: IO a
cancel = do
  putStrLn "Operation cancelled. Returning to main menu …"
  error "Cancelled"

-- | Common validators
isAlphaOnly, isAlnumOnly, isNumericOnly :: String -> Bool
isAlphaOnly   = all isAlpha
isAlnumOnly   = all isAlphaNum
isNumericOnly = all isDigit
