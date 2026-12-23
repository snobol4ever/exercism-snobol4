# Hints

## General

- A loop needs a label at its top, a statement that tests and leaves with `:F(label)`, and a goto back to the top.
- A guarded step such as `step = LT(step, input.steps) step + 1` counts and tests in one statement.
- Each label can be used once in a file, so every loop needs labels of its own: start them with the name of the section, as in `picture_next`.
- Give every variable of a loop its first value before the loop starts.
- When the tests are stopped after 15 seconds, a loop does not end: the introduction shows how `&STLIMIT` finds it.
- The tutorial explains [the statement that counts][counting].

## 1. Draw the stairs

- Keep the row of the last step in a variable, and make it one `#` longer each time round the loop.
- Gather the picture in a second variable, which starts as the null string.
- The picture needs a blank in front of every step but the first.

## 2. Find the tallest stairs that a pile of blocks can build

- Keep the number of blocks that are left in a variable.
- The next step needs one block more than the number of steps built so far.
- The loop ends when the blocks that are left are too few for the next step, and that may be before the first step.

## 3. Count the blocks in a picture

- Let a counter run from 1 to the `SIZE` of the picture.
- `SUBSTR(input.picture, place, 1)` is the character at that place.
- A guarded assignment adds 1 to the count only when the character is a `#`.
  The goto back to the top of the loop must be taken whether it did or not.

[counting]: https://www.regressive.org/snobol4/docs/burks/tutorial/ch2.htm#2.3.1
