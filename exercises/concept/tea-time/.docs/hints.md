# Hints

## General

- A statement such as `result = GE(input.degrees, 100) 'steam'` assigns only when its guard succeeds.
- Write the guard after the `=`, and the name of a predicate directly against its `(`.
- `result` keeps its value from the test before, so a section has to assign to it in every test: begin with the answer for the usual case, and change it in guarded statements.
- CSNOBOL4's manual lists the [built-in functions][functions], the predicates among them.

## 1. Say what is in the kettle

- One of the three words is the usual case, and each of the other two has a guard.
- `LE` and `GE` compare numbers.

## 2. Decide when to pour the green tea

- Two tests must hold together.
- Guards written side by side must all succeed.

## 3. Switch the kettle off

- The answer is `off` when any one of three tests holds: give each test a statement of its own.
- `EQ` compares numbers, and `IDENT` compares words.

## 4. Read the dial

- First work out the heat that the dial asks for, and keep it in a variable of your own.
- `INTEGER` succeeds for a string of digits and fails for a word, whichever word it is.
- A guard may stand in front of the very value that it has tested.
- Your own variable keeps its value from the test before, as `result` does: give it a value in every test.

## 5. Pour the first cup

- `LGT(a, b)` succeeds when `a` comes after `b`, which is the order of the alphabet for names that are written alike.
- Begin with one of the names, and change to the other when the first one comes later.

[functions]: https://www.regressive.org/snobol4/csnobol4/curr/doc/snobol4func.1.html
