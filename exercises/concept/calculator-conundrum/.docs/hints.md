# Hints

## General

- `IDENT(a, b)` succeeds when two strings are the same, and a goto on success leads to the statement for that operation.
- CSNOBOL4 has a page with [all its errors][errors], and one with [its keywords][keywords].

## 1. Do the calculation

- Each operation needs a statement of its own, with a label.
- Join the parts of the line with blanks between them, in quotes.

## 2. Take whole numbers only

- `INTEGER(x)` succeeds when `x` is a whole number, and fails for a word and for a number with a fraction.
- Two predicates side by side, in parentheses, make one test, and both must succeed.
- Ask before any statement calculates.

## 3. Survive what the interpreter refuses

- While `&ERRLIMIT` is above 0, an error makes its statement fail.
- Give every statement that calculates a goto for failure.
- `&ERRTYPE` holds the number of the last error and `&ERRTEXT` its text.
- `&ERRTYPE` keeps its number after the error is over: look at it only on the path of a calculation that failed.
- Set `&ERRLIMIT` back to 0 on every path out of the section: the path of a calculation that was done needs it most, because no error has used the limit up.
- When a test of the limit fails, print `result` under `done` to see where the limit stands.

## 4. Add two operations

- `REMDR(a, b)` gives the remainder, and `a ** b` the power.
- Send their failures to the label that the division uses.

[errors]: https://www.regressive.org/snobol4/csnobol4/curr/doc/snobol4error.1.html
[keywords]: https://www.regressive.org/snobol4/csnobol4/curr/doc/snobol4key.1.html
