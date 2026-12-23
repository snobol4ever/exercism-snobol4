# Hints

## General

- A replacement statement gives its subject a new value. Copy `input.line` into a variable of your own, repair that, and assign it to `result`.
- To replace every match, send the statement back to itself with a goto on success.
- A label can stand in the file once. Give the loop of every section a label of its own, and do not use `done`, which ends the stub.
- A statement that fails changes nothing, so a line that needs no repair comes through as it is.
- The tutorial has a section on [pattern matching with replacement][replacement]. It writes a match without the `?`.

## 1. Spell out the ampersand

- One statement replaces one `&`.
- The loop ends by itself when no `&` is left, because the statement then fails.

## 2. Make one blank of several

- A loop that replaces `SPAN(' ')` by one blank never ends: the new blank matches the pattern again.
- Describe only what has to change: a blank with more blanks behind it.

## 3. Close up the marks

- The pattern is a run of blanks and then one of the two marks.
- Everything that the pattern matched is replaced, so the mark has to be put back: capture it, and make it the new piece.

## 4. Start every sentence with a capital

- The front of the line needs a statement of its own, pinned with `POS(0)`.
- `ANY(&LCASE)` matches one small letter. Capture it, and use it in the new piece.
- `REPLACE` with `&LCASE` and `&UCASE` turns a small letter into a capital.
- The period and the blank are matched to find the place, so the new piece has to put them back.

## 5. Find the word that was typed twice

- Take the words off the front of the line one by one, with the loop that takes a string apart.
- Join a blank to the end of the line first, so that the last word is found like the others.
- Keep the word of the round before in a variable, and compare each new word with it.
- Variables keep their values from one test to the next: give that variable the null string before the loop starts.

[replacement]: https://www.regressive.org/snobol4/docs/burks/tutorial/ch4.htm#4.9
