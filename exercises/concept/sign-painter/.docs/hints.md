# Hints

## General

- `SIZE(input.word)` is the number of letters in the word.
- Put a blank on each side of every operator.
- A section may hold more than one statement: add lines above the one with the goto, and keep a value that you need twice in a variable of your own.
- The tutorial explains the [arithmetic operators][operators].

## 1. Count the blanks in front of a centered word

- The blanks share the places that the word does not need.
- Dividing two integers with `/` drops the fraction.
- The subtraction has to be done before the division: use parentheses.

## 2. Count the blanks behind a centered word

- The blanks behind are the ones that are not in front.
- Or round the division up: add one less than the divisor before you divide.

## 3. Count the copies in a border

- Every copy but the last has a blank behind it.
- Think of a board that is one place longer: then every copy can have its blank.

## 4. Count the places that are left over

- The function `REMDR` gives the remainder of a division.
- If you work the answer out from the number of copies, keep that number in a variable: `*` is done before `/`, so a division in the middle of a product needs parentheses.

## 5. Measure a new board

- When either side of `/` is a real, the quotient is a real.
- `CONVERT(x, 'INTEGER')` drops the fraction of a real: a part of a letter is not painted.
- A number that is joined to a string becomes a string.
- Keep the number in a variable of your own, and the word in another: a guard with `EQ` can change the word.
- `result` must hold a string or an integer: a real in it is an error in the tests.

[operators]: https://www.regressive.org/snobol4/docs/burks/tutorial/ch1.htm#1.2
