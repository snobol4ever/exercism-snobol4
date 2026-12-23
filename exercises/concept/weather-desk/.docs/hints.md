# Hints

## General

- A capture is a `.` behind a pattern, with a blank on each side, and then a variable.
- A capture can assign straight to `result`.
- A match that fails assigns nothing, so the answer for "not found" can be assigned first.
- `result` keeps its value from one test to the next. Give it a value in every section, whatever the report is.
- A section may hold several statements, and its last line, the one with the goto, stays where it is.
- The tutorial has a section on [capturing match results][capturing]. It writes a match without the `?`.

## 1. Find the weather

- A capture behind alternatives tells which of them matched.
- The `.` belongs to the one pattern in front of it: put the alternatives in parentheses.
- The scanner finds the leftmost match, so the order of the five words in your pattern does not matter here.

## 2. Find the place

- `REM` matches everything from the cursor to the end of the subject.
- The blanks around `in the` are characters of the report, so they belong inside the quotes.

## 3. Write the headline

- One pattern can have two captures.
- Patterns side by side must match one after the other, with nothing between them.
- The second statement joins the two captured pieces, with the colon and the blank as a string between them.

## 4. Tell a storm from a storm

- When two alternatives match at the same place, the one that is written first is found.
- Write the longer word in front of the word it begins with.

## 5. Find the weather at the end of the day

- A `$` in place of the `.` assigns each time its pattern matches, also in an attempt that the scanner gives up afterwards.
- Make the attempts fail with a pattern behind the alternatives that takes no characters and holds only at the end of the report. Whether the last attempt fails too does not matter.
- A string behind the alternatives will not do: the scanner does not try a weather word when too little of the report is left for the word and the string.
- After the statement, whether it succeeded or failed, the variable holds the piece that was assigned last.

[capturing]: https://www.regressive.org/snobol4/docs/burks/tutorial/ch4.htm#4.7
