# Hints

## General

- Each task takes one or two pattern matches.
- A variable that holds a string, such as `input.hidden`, can stand in a pattern where the string could.
- The number in the parentheses of `LEN` and `TAB` can be a variable or a sum.
- When a match fails, nothing is assigned, and `result` still holds the answer of the test before. Give `result` its value for that case first.
- To see where the scanner is, put `@OUTPUT` into your pattern for a while.
- The reference manual lists the [pattern functions][pattern-functions].

## 1. Find where a word hides

- `@` in front of a variable assigns the cursor to that variable, and takes no character.
- Put it in front of the short word in the pattern.
- The cursor counts from 0, and the puzzle counts from 1.
- Give `result` its `0` first, in case the word is not there.

## 2. Take what stands in front

- Take two steps: find where the short word starts, as in task 1, and then take that many letters from the front of the long word.
- The number that `@` gave you can be the number of a `LEN` or of a `TAB` in a second match.
- Pin the second match with `POS(0)`, so that the letters are the first ones.

## 3. Solve a clue

- The piece starts with one known letter and ends with another, and `LEN` counts the letters between them. How many are there in a piece of `input.count` letters?
- Do not pin this pattern: the scanner tries one start after another, and goes on when a piece does not fit.
- To capture what several parts of a pattern matched together, put them in parentheses, with the capture behind the closing one.

## 4. Announce a winner

- The name ends at the comma, wherever that is: `BREAK` finds it.
- The prize starts at the 29th character, which is cursor 28: `TAB(28)` matches everything up to there, from where the cursor is.
- `TRIM` takes the blanks off the end of a piece.

[pattern-functions]: https://www.regressive.org/snobol4/docs/burks/manual/ch7.htm#7.2
