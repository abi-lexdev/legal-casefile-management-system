-- | Main.hs
--   Program entry point and menu dispatcher.

module Main where

import CSVStore
import UI
import Operations

main :: IO ()
main = do
  ensureCSV
  putStrLn "Welcome to your Casefile Management System"
  menuLoop

menuLoop :: IO ()
menuLoop = do
  printMainMenu
  choice <- getLine
  case choice of
    "1" -> addCasefile >> menuLoop
    "8" -> putStrLn "Thank you for using the Casefile Management System!"
    _   -> putStrLn "Invalid selection." >> menuLoop
