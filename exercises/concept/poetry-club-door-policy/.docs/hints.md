# Hints

## General

- A section may hold more than one statement: add lines above the one with the goto, and keep a helper value in a variable of your own.
- Write the name of a function directly against its `(`.
- When a statement fails, its variable keeps the value that the test before left in it.
- CSNOBOL4's manual lists the [built-in functions][functions].

## 1. Get the first letter of a line

- `SUBSTR` takes a part of a string, and the first character is at position 1.

## 2. Write the password

- Take the word apart into its first letter and the rest, change each part, and join the parts again.
- `SUBSTR` with two arguments gives everything from a position to the end.
- `REPLACE` with `&LCASE` and `&UCASE` turns small letters into capitals, and with the two the other way round, capitals into small letters.

## 3. Get the last letter of a line

- `TRIM` removes the blanks at the end of a string.
- `SIZE` gives the length of a string, which is also the position of its last character.

## 4. Knock on the door

- `DUPL` repeats a string, and `SIZE` says how often.
- A string that is repeated with its blank ends in a blank.

[functions]: https://www.regressive.org/snobol4/csnobol4/curr/doc/snobol4func.1.html
