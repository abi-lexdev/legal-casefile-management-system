-- | CSVStore.hs
--   Handles all CSV persistence logic.
--   Demonstrates correct and idiomatic use of the cassava library.

module CSVStore where

import qualified Data.ByteString.Lazy as BL
import Data.Csv
import System.Directory
import Types

csvFile :: FilePath
csvFile = "allcases.csv"

-- | Ensures the CSV file exists before any operation.
ensureCSV :: IO ()
ensureCSV = do
  exists <- doesFileExist csvFile
  if exists
     then return ()
     else BL.writeFile csvFile $
            encodeDefaultOrderedByName ([] :: [Casefile])

-- | Loads all casefiles from CSV into memory.
loadCases :: IO [Casefile]
loadCases = do
  content <- BL.readFile csvFile
  case decodeByName content of
    Left _        -> return []
    Right (_, v)  -> return (toList v)

-- | Writes the full casefile list back to CSV.
saveCases :: [Casefile] -> IO ()
saveCases cases =
  BL.writeFile csvFile $
    encodeDefaultOrderedByName cases
