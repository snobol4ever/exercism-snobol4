# Hints

## General

- A definition is a call of `DEFINE` with a goto over the body, the body under a label with the function's name, and a label after the body for that goto.
- Inside the body, the answer goes into the variable that has the function's name, and `:(RETURN)` leaves the function.
- Write the prototype without blanks: `'counted(number,word)'`.
- Every label in the file must be different, so start the labels inside a function with the function's name.
- When every test ends with `Return from level zero`, a goto over a body is missing.
- When the tests are stopped after 15 seconds, a loop in a function does not end: `&STLIMIT`, from the `loops` concept, finds it.
- The tutorial has a section on [program-defined functions][functions].

## 1. Make a plural by the rules

- `RPOS(0)` pins a pattern to the end of the word.
- `NOTANY('aeiou')` matches one character that is not a vowel.
- A replacement that fails changes nothing, so a rule that does not apply can be tried and left behind.
- A variable that a capture needs is best made a local variable.

## 2. Look up the plurals that follow no rule

- One match does the work, as in the function `points` of the introduction: the word, a blank, and then everything up to the comma.
- The word must be found whole, and `mouse` is also the end of `dormouse`.
  Put a blank in front of the list, as `points` puts a comma and a blank in front of its sheet, and every word has a blank on both sides.
- Do that to a copy of the list in a local variable, and not to `odd_plurals` itself, which is a variable of the program.
- A goto with `S(RETURN)` and `F(FRETURN)` on the match makes the function fail when the match fails.

## 3. Ask the list first

- A statement that assigns the value of `odd_plural(word)` fails when the function fails, and its goto can tell the two cases apart.

## 4. Put a number in front

- `EQ(number, 1)` and `EQ(number, 0)` pick out the two special cases.
- Call `plural` for the plural.

## 5. Tally the animals

- Take the first name off the front of the string, with the loop that takes a string apart, and keep it in `kind`.
- Then count that name: take each one of it that is left out of the string, in a loop of its own, and add 1 each time.
  The function `count` of the introduction has such a loop.
- A name must be found whole, and `ox` is also the end of `fox`.
  With a blank at each end of the string, every name has a blank on both sides.
  Put one blank back in the place of what you take out.
- Join `counted(number, kind)` to the answer, with `', '` in front of every count but the first.
- Name `kind` and `number` behind the `)` of the prototype, and they are the function's own.

[functions]: https://www.regressive.org/snobol4/docs/burks/tutorial/ch6.htm#6.1
