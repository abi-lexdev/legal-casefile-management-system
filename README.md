# Casefile Management System

A command-line legal casefile manager written in **Haskell**, storing records in a
plain CSV file. Built as the PRG2201 final project at APU.

Designed for a conveyancing practice: it tracks property casefiles (case reference,
client, IC number, title and lot numbers, property areas, loan details) and can
estimate the statutory legal fees and stamp duties involved in a transaction.

## Features

| Menu option | What it does |
|---|---|
| 1. Add casefile | Guided entry with per-field validation and confirmation |
| 2. Update casefile | Select a record and edit individual fields |
| 3. Delete casefile | Two-stage confirmation before removal |
| 4. View summary | Tabulated overview of all stored casefiles |
| 5. Generate report | Writes a detail report for a selected casefile to disk |
| 6. Legal Calculator | Estimates legal fee, transfer stamp duty and loan stamp duty |
| 7. Exit | Clean shutdown |

### Legal calculator

Malaysian conveyancing conventions are implemented directly:

- **Legal fee** — 1.25% up to RM 500,000, 1% on the next RM 7,000,000
- **Transfer stamp duty** — tiered at 1% / 2% / 3% / 4% across price bands
- **Loan stamp duty** — 0.5% of the loan amount

## Design

```
app/
├── Main.hs         Entry point and menu dispatcher
├── Types.hs        Casefile record type
├── CSVStore.hs     Persistence via the cassava library
├── Validation.hs   Reusable prompted-input validation
├── Operations.hs   Use-case logic (CRUD, reporting, calculator)
└── UI.hs           Presentation helpers
```

Points worth noting:

- **Generic CSV codecs.** `Casefile` derives `Generic`, and `FromNamedRecord` /
  `ToNamedRecord` / `DefaultOrdered` instances are empty declarations — cassava
  generates the parsing from field names.
- **Higher-order validation.** `promptValidated :: String -> (String -> Bool) -> IO String`
  takes a predicate, so one function serves every validated field.
- **Pure calculation split from IO.** `calcLegalFee` and `calcTransferStampDuty`
  are pure functions; only the prompts around them touch IO.
- Compiles with `-Wall` with no warnings.

## Requirements

- GHC 9.x
- cabal 3.0+

## Run

```bash
cabal build
cabal run casefile-system
```

The program creates `allcases.csv` on first launch if it does not exist, and ships
with sample data.

## Data

`allcases.csv` holds the casefile records with a header row:

```
caseRef, customerName, icNo, address, purchasePrice, titleNo, lotNo,
builtUpArea, landArea, loanAmount, loanTenure, interestRate
```

The bundled data is fictional sample data for demonstration.

## Notes

Published as a portfolio piece demonstrating functional programming, typeclass
derivation and pure-functional domain logic in Haskell — not as production software.

## Author

Abigail Lim Ern Tze
