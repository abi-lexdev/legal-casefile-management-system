-- | UI.hs
--   All console output and formatting logic.
--   Keeps UI concerns separate from business logic.

module UI where

import Data.List (intercalate)
import Numeric (showFFloat)

-- | Prints the main menu.
printMainMenu :: IO ()
printMainMenu = do
  putStrLn ""
  putStrLn "1. Add new casefile"
  putStrLn "2. Update casefile"
  putStrLn "3. Delete casefile"
  putStrLn "4. View individual casefile"
  putStrLn "5. View summary of casefiles"
  putStrLn "6. Generate report"
  putStrLn "7. Legal Calculator App"
  putStrLn "8. Exit system"
  putStr "Please enter the number of the option you wish to select from the list above: "

-- | Formats numeric values as currency (comma-separated, 2 decimals).
formatRM :: Double -> String
formatRM x =
  let s = showFFloat (Just 2) x ""
      (a,b) = span (/='.') s
  in reverse (intercalate "," (chunksOf 3 (reverse a))) ++ b
