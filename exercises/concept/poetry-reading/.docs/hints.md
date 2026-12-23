# Hints

## General

- Copy each line into a plain variable as you read it, and work with the copy.
- Every section needs its first values, a count of `0` or the null string: the variables keep their values from one test to the next.
- Give the labels of each section names of their own: a label that is used twice gives no message, and the later one wins.
- To see what a loop reads, print it between brackets: `OUTPUT = '[' text ']'`.
- When the tests stop with `Limit on statement execution exceeded`, a loop of yours does not end.
  The first statement of the stub has stopped it; without that statement the tests would never finish on your own computer.
- CSNOBOL4's page on [input and output][snobol4io] describes the function `INPUT` in full.

## 1. Open the poem and count its lines

- `INPUT(.line, 20, , input.file)` opens the file whose name is in `input.file`, and fails when there is no such file.
- Without a goto for that failure the solution goes on without a file: its loop then reads a variable that is not attached, and such a read never fails.
- The label `done` can have statements of its own: `ENDFILE` with the unit, and `DETACH` with a dot and the variable.
  Both are safe when the poem was never opened: closing a unit that is not open, or detaching a variable that is not attached, does nothing.
- When a test says that the poem is not closed or the variable is not free, look for a way out of a section that does not pass `done`, and at the two statements there.
- When a test of `tidy` answers `the poem is not open`, the poem was not opened at the top of the solution, or not with the variable `line`.
- A read loop ends when the read fails.
- An empty line does not fail: its value is the null string, and `DIFFER(text)` succeeds only for a line that has something in it.

## 2. Find a line by its number

- Count the lines as in the first task, and leave the loop when the count is the number that is wanted.
- Assign `no such line` before the loop starts, and the right line when it is found.
- `&TRIM = 1`, set before the file is read, drops the blanks at the end of every line.

## 3. Spell the hidden word

- Start with an empty word, and add one letter for every line.
- A pattern that is pinned with `POS(0)` and takes one letter with `ANY` captures the first letter of a line, and fails for an empty line.

## 4. Count a word

- Read a line, put a blank behind it, and take the words off it one by one, as the introduction does to find the longest word.
- Compare each word with the one that is wanted, with `IDENT`: a pattern match would also find `the` inside `they`.
- `REPLACE(text, &UCASE, &LCASE)` turns a line into small letters, and it does the same for the word that is wanted.

## 5. List the rhymes

- The last word of a line is a run of letters that ends where the line ends.
- `SPAN` with the letters, and `RPOS(0)` behind it, finds that run, once the blanks at the end of the line are gone.
- The list needs a blank in front of every word but the first: `DIFFER(list)` succeeds when the list is not empty.

## 6. Turn away a poem that is not there

- Send the failure of the statement that opens the poem to a statement of your own, which assigns `no such poem` and goes to `done`.
- Put that statement where no section runs into it.

[snobol4io]: https://www.regressive.org/snobol4/csnobol4/curr/doc/snobol4io.1.html
