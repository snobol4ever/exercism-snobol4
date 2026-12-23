# Hints

## General

- `DATA` and `DEFINE` both take a prototype string, and neither prototype may have a blank in it.
- Every label in the file must be different, so start the labels inside a function with the function's name.
- A function that does not return a value still has to leave with `:(RETURN)`.
- Until the type exists, the tests print `The data type clue is not defined yet.`
- The tutorial has a section on [program-defined data types][data-types].

## 1. Define the clue

- The prototype has the name of the type, and then the names of the fields in parentheses with commas between them.
- One call of `DATA` is all that this task needs.

## 2. Describe a clue

- Each field name is a function that takes a card and gives the value of that field.
- Join the three parts by writing them side by side.

## 3. Hide a clue somewhere else

- A field function can stand on the left of an assignment.
- The function gets the card itself, not a copy, so the change is still there after it returns.

## 4. Lay the trail

- Join a semicolon to the end of the string, and take one place off its front at a time, as the Replacement concept shows.
- A new card is put in front of the trail that is there already: the trail so far is the third argument of `clue`, and the new card is the trail from then on.
- A trail without cards is the null string, and `DIFFER` with one argument tells you whether there is a card to lead to.
- A variable may have the name of a field, such as `place` or `hint`.
- The place for the hint is a field of the card that the new card leads to.
- Inside a function, its own name is a variable that holds the null string at the start: it can hold the trail while it grows.

## 5. Walk the trail

- The parameter of a function is a variable of its own, so the loop can use it to step along the trail.
- `DIFFER(card)` fails when `card` is the null string, which is what the field `next` of the last card holds.
- Test the card before you ask for one of its fields: a field function that is given the null string stops the program.
- Put ` > ` behind every place, and take the last one off at the end.

[data-types]: https://www.regressive.org/snobol4/docs/burks/tutorial/ch6.htm#6.2
