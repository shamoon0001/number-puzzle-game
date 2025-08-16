# Number Puzzle (Flutter)

A lightweight number-matching puzzle inspired by KiwiFun's "Number Master", with a custom rule set:

- **Match Rule:** Tap two cells that are **equal** OR their **sum = 10**.
- **Matched cells are NOT removed** — they stay visible but turn **dull (faded)**.
- **Invalid pair** gives **shake + red flash** feedback.
- **3 Levels**, each **2 minutes**. Difficulty increases via larger max values and fewer empty rows.
- **Start grid:** Only **3–4 rows** are filled; rest are empty.
- **Add Row:** Button fills the **next empty row** (limited per level).

## Tech
- Flutter (stable)
- State management: **Provider**
- Clean modular structure (models / services / provider / widgets / screens)

## Folder Structure
