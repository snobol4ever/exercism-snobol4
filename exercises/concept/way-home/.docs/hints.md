# Hints

## General

- A predicate on a line of its own is a test, and `:S(label)` after it goes to the label when the test succeeds.
- Put a label on the first statement of a way, and a label on the place where the ways meet.
- A label does not stop the program: the last statement of a way needs a goto to the place where the ways meet, or the walk runs on into the way below it.
- A goto is added at the end of a statement that is already there, after two blanks and a colon.
- The tutorial explains [the parts of a statement][statement], the goto among them.

## 1. Cross the river

- `IDENT(input.river, 'high')` succeeds when the river is high.
- The way by the stones must jump over the mill and the bridge.

## 2. Choose a way by the weather

- Two tests in a row, each with a goto, pick out the sun and the snow.
- After the tests the program goes on with the next line, and that is the way across the meadow.
  The last test can have a goto for failure as well as one for success.
- Three ways meet at the gate, so two of them end with a goto.

## 3. Take the ferry if you can

- The storm and the pocket without coins lead to the same label.
- A guard in front of `coins - 2` makes that statement fail when the coins are too few, and its goto can depend on that.
- Test for the storm before anybody pays.

## 4. Write the last stretch

- Each place takes two statements, as in the other sections: one for `way` and one for `minutes`.
- Two predicates side by side, in parentheses, make one test, and both must succeed.
- The way that stands first in the file must jump over the other one, and both run on into the statements for the farm.

[statement]: https://www.regressive.org/snobol4/docs/burks/tutorial/ch2.htm#2.2
