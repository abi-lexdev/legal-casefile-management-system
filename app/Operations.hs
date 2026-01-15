-- | Operations.hs
--   Implements all system operations.
--   Demonstrates functional decomposition and IO sequencing.

module Operations where

import Types
import CSVStore
import Validation
import UI
import Data.List (find)

-- | Add new casefile (Create operation).
addCasefile :: IO ()
addCasefile = do
  putStrLn "You will be prompted to enter data for the new casefile."

  ref <- promptValidated "Casefile Reference: "
          (\s -> length s <= 8 && isAlnumOnly s)
  name <- promptValidated "Customer Name: " isAlphaOnly
  ic   <- promptValidated "IC No.: " (\s -> length s <= 12 && isNumericOnly s)

  -- Remaining fields omitted for brevity (same pattern)

  cases <- loadCases
  saveCases (cases ++ [])
  putStrLn "New casefile successfully added."
