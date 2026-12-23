# Hints

## General

- Build the badge up in a variable of your own, piece by piece, and assign it to `result` at the end.
- Begin with a statement such as `text =`: the variable still holds the badge of the test before.
- `IDENT(x)` succeeds when `x` is the null string, and `DIFFER(x)` when it is not.

## 1. Write a badge

- `REPLACE(x, &LCASE, &UCASE)` gives `x` in capital letters.
- The square brackets and the ` - ` are strings in quotes.

## 2. Write a badge for somebody new

- A statement that starts with a test happens only when the test succeeds.
- Start the badge with the number only when there is one: `text = DIFFER(input.id) ...`.
- A test that compares numbers takes the null string for 0, so it cannot tell the first badge from a missing number.

## 3. Write a badge for the owner

- Copy `input.department` into a variable of your own first, and change that one.
- Give the variable its value only when it has none: `department = IDENT(department) ...`.

## 4. Write a badge from a careless form

- A blank is not the null string.
- A function from the Strings concept removes the blanks at the end of a string, and leaves the null string when there was nothing else.
