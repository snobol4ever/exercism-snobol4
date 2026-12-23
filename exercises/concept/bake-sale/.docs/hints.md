# Hints

## General

- A key that has not been used yet gives the null string, which counts as 0.
- The key in the brackets can be a variable that holds a word.
- Give your counters and lists their first values in each section: variables keep their values from one test to the next.
- Every label in the file must be different, so give the labels of each section names of their own.
- The tutorial has a section on [tables][tables], and `SORT` and `RSORT` are in the list of [CSNOBOL4's functions][functions].

## 1. Count the sales

- `TABLE()` makes the table.
- Join a semicolon to the end of `input.sales`, and take one sale off its front at a time, as the Replacement concept shows.
- For each sale, add 1 to the element of `tally` that has the sale as its key.
- Adding 0 to a table element turns the null string of a missing key into the number 0.

## 2. Find the best seller and the slowest

- A second argument of `2` makes `SORT` and `RSORT` go by the values.
- One of the two has the largest value in its first row, and the other the smallest.
- The key of a row is in its first column, and the value in its second.

## 3. Write the summary for the notice board

- `SORT(tally)` gives the rows in the order of their keys.
- Build the string up row by row in a loop that ends when a row is missing.
- Put a semicolon behind every row, and take the last one off at the end.

## 4. Count the money

- Take the price list apart as you did the sales, and look each kind up in `tally`.
- Two captures in one pattern take the kind and the price off the front of the list.
- The price is a string of digits, which counts as a number in a sum.

## 5. See what was left over

- Put every kind of the price list that `tally` does not have into a table of its own, and go through that table with `SORT`.
- `IDENT` with one argument succeeds when a key has no value.
- `SORT` fails when the table has no key at all, which is the day on which every kind was bought.
- A statement that fails leaves its variable as it was, with the rows of the test before: give that statement a goto.

[tables]: https://www.regressive.org/snobol4/docs/burks/tutorial/ch5.htm#5.5
[functions]: https://www.regressive.org/snobol4/csnobol4/curr/doc/snobol4func.1.html
