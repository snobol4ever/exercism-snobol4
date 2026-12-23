# Hints

## General

- `EVAL` works out an expression that is held in a string, and `CODE` compiles statements that are held in a string.
- Every label in the file must be different, so give the labels of each section names of their own.
- The tutorial has a section on [run-time compilation][run-time].

## 1. Work out a piece

- The piece is an expression: `EVAL` gives its value.
- `EVAL` sees the variables of the program, so it knows the facts.
- Give `result` the word `nothing` first: when `EVAL` fails, the assignment that follows is not made.

## 2. Fill in a letter

- Work on a copy of `input.letter` in a variable of your own.
- A pattern finds the opening brace, captures everything up to the closing brace, and takes that brace too.
- The replacement statement of the lesson, in a loop, stops at the first piece that fails, and leaves that piece and all the pieces after it in the letter.
- Find the piece in one statement, without replacing it.
- Work it out in a statement of its own, into a variable to which you have assigned the null string first.
- Then replace the first pair of braces of the letter, and what is between them, by that variable.
- Every turn of the loop has to take one pair of braces away, or the loop never ends.

## 3. Read the card of a family

- In a string for `CODE`, a statement without a label starts with a blank, and `input.card` has no blank at its front.
- The new statements must end with a goto that brings the program back: join `'; :(label)'` to the end of the string.
- That goto can lead straight to the section of task 2, which then fills in the letter.
- Keep what `CODE` gives in a variable, and go to it with a direct goto, `:<variable>`.
- `CODE` fails when the card cannot be compiled.

[run-time]: https://www.regressive.org/snobol4/docs/burks/tutorial/ch7.htm#7.7
