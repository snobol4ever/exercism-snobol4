# About

A table holds values, like an array, but its elements are not numbered.
Each value is kept under a key, and the key can be any value, most often a string.
A table has no fixed size: it grows as keys are added.

## Making and using a table

The function `TABLE` makes an empty table.
An element is written as the table followed by the key in square brackets, and it is used like a variable.
In a game of hopscotch a hop is worth 1 point, a skip 2, and a jump 3.

```snobol4
  worth = TABLE()
  worth['HOP'] = 1
  worth['SKIP'] = 2
  worth['JUMP'] = 3
  move = 'SKIP'
  OUTPUT = 'A ' move ' is worth ' worth[move] '.'
```

```text
A SKIP is worth 2.
```

The key in the brackets can be any expression.
Most often it is a variable, and most often that variable holds a word that a pattern took out of a text.

## A table, or a variable for each word

The [Indirection][concept-indirection] concept keeps the worth of a move in a variable that has the name of the move, and reaches it with `$move`.
That works until a word of the data is the name of one of the program's own variables: the word `score` in a round then reaches the variable `score`.

A table has no such trap.
Its keys are its own, apart from the names of the program, so any word can be a key, also `score`, `round`, or `OUTPUT`.
And a table knows its keys, which a program that keeps its data in variables does not: it can list them, as "Going through a table" shows.
So data that comes from outside belongs in a table.

## Keys that are not there

Looking up a key that was never used does not fail.
It gives the null string, which counts as 0 in arithmetic.
The round below holds a word that is not a move, and it adds nothing to the score.

```snobol4
  worth = TABLE()
  worth['HOP'] = 1
  worth['SKIP'] = 2
  worth['JUMP'] = 3
  round = 'HOP TWIRL JUMP '
  score = 0
next  round ? POS(0) BREAK(' ') . move ' ' =  :F(show)
  score = score + worth[move]  :(next)
show  OUTPUT = score
  OUTPUT = 'A TWIRL is worth (' worth['TWIRL'] ') or (' worth['TWIRL'] + 0 ').'
  OUTPUT = IDENT(worth['TWIRL']) 'A TWIRL is not on the list.'
```

```text
4
A TWIRL is worth () or (0).
A TWIRL is not on the list.
```

Joined to a string, the value of a missing key shows as nothing: add 0 to it where a `0` should be seen.
`IDENT` with one argument asks whether a key has a value, and `DIFFER` asks the opposite.

## Counting

Because a missing key counts as 0, a table can count things without first asking whether it has seen them before.
The first time a word comes by, 1 is added to the null string; after that, to the count so far.

```snobol4
  round = 'SKIP HOP JUMP HOP SKIP HOP '
  tally = TABLE()
next  round ? POS(0) BREAK(' ') . move ' ' =  :F(show)
  tally[move] = tally[move] + 1  :(next)
show  OUTPUT = tally['HOP'] ' hops, ' tally['SKIP'] ' skips, ' tally['JUMP'] ' jump'
```

```text
3 hops, 2 skips, 1 jump
```

[![Each time round, the loop takes a move off the front of round and adds 1 to the entry of the table that has the move as its key. An entry that was never set counts as 0.][tables-counting]][tables-counting-steps]

The program never names the moves while it counts: the keys come out of the data.
A value can come out of the data too: a string of digits counts as a number in a sum, so a number that a pattern took out of a text can be added and multiplied as it is.

## Going through a table

The last statement above had to know which keys to ask for.
The keys of a table have no numbers, so a counter cannot walk through it.
Three functions turn a table into an array with a row for each key.
The array has two columns, the key in column 1 and the value in column 2, and an element of it is written with two numbers: the row, a comma, and the column.

- `CONVERT(tally, 'ARRAY')` gives the rows in the order in which the keys were first used.
- `SORT(tally)` gives them in the order of the keys.
- `RSORT(tally)` gives them in the opposite order.
  A second argument of `2` makes `SORT` and `RSORT` go by the values instead of the keys, so the first row of `RSORT(tally, 2)` has the largest value.

The function `list` below walks through such an array, and ends when it asks for a row that the array does not have.

```snobol4
  DEFINE('list(rows)row')  :(list_end)
list  row = row + 1
  list = list rows[row,1] ' ' rows[row,2] ', '  :S(list)
  list ? ', ' RPOS(0) =  :(RETURN)
list_end
  round = 'SKIP HOP JUMP HOP SKIP HOP '
  tally = TABLE()
next  round ? POS(0) BREAK(' ') . move ' ' =  :F(show)
  tally[move] = tally[move] + 1  :(next)
show  OUTPUT = 'As they came: ' list(CONVERT(tally, 'ARRAY'))
  OUTPUT = 'By key: ' list(SORT(tally))
  OUTPUT = 'Most first: ' list(RSORT(tally, 2))
  OUTPUT = 'Rows and columns: ' PROTOTYPE(SORT(tally))
```

```text
As they came: SKIP 2, HOP 3, JUMP 1
By key: HOP 3, JUMP 1, SKIP 2
Most first: HOP 3, SKIP 2, JUMP 1
Rows and columns: 3,2
```

`PROTOTYPE` gives the size of the array as a string, and the number in front of its comma is the number of keys.
When two keys have the same value, a sort by value leaves them in the order in which they were first used.

All three functions fail when the table has no key with a value, because there is no array without rows.
The variable on the left then keeps what it held before, which on this track is the array of the test before, so give the statement a goto when the table may be empty.

```snobol4
  empty = TABLE()
  rows = SORT(empty)  :S(skip)
  OUTPUT = 'An empty table has no rows.'
skip
```

```text
An empty table has no rows.
```

`SORT` and `RSORT` are additions of CSNOBOL4 and SPITBOL; `CONVERT` is the original way.

## Taking an entry out

Assigning the null string to an element takes it out of the table.
`SORT`, `RSORT` and `CONVERT` list only the keys that have a value.

```snobol4
  tally = TABLE()
  tally['HOP'] = 3
  tally['SKIP'] = 2
  tally['JUMP'] = 1
  tally['JUMP'] =
  twirls = tally['TWIRL']
  OUTPUT = PROTOTYPE(SORT(tally))
```

```text
2,2
```

Two rows are left.
The key `JUMP` is gone, and the key `TWIRL`, which was only looked up, never got a row.
A count of `0` does have a row, because `0` is not the null string.

## Keys

A key can be any value, and values of different kinds are different keys.
The integer `1` and the string `'1'` are two keys, so take care with a key that comes out of a pattern match: it is a string, even when it is made of digits.

```snobol4
  seat = TABLE()
  seat[1] = 'Ada'
  seat['1'] = 'Ben'
  OUTPUT = seat[1] ' and ' seat['1']
  seat[1 + 0] = 'Cleo'
  OUTPUT = seat[1]
```

```text
Ada and Ben
Cleo
```

To use numbers from a match as keys, add 0 to them first, which turns them into integers.
The order of `SORT` shows why it matters: keys that are strings are sorted as text, so the string `10` comes before the string `9`, and keys that are integers are sorted as numbers.

Capital and small letters are different in a key, as in any string.

## One table, several names

Like an array, a table is not copied by an assignment or when it is passed to a function.
Both names then stand for the same table.

`COPY`, which makes a second array, does not take a table: it stops the program with the error `Illegal data type`.
Two conversions make a second table with the same entries.

```snobol4
  worth = TABLE()
  worth['HOP'] = 1
  worth['JUMP'] = 3
  rainy = CONVERT(CONVERT(worth, 'ARRAY'), 'TABLE')
  rainy['JUMP'] = 6
  OUTPUT = worth['JUMP'] ' and ' rainy['JUMP']
```

```text
3 and 6
```

## Tables and arrays

Use an array when the elements are numbered and their number is known, and a table when the keys are words, or when you cannot tell in advance how many there will be.

A table whose keys are the integers 1, 2, 3 and so on does the work of an array that grows.
A missing key does not fail, though, so the loop of the [Arrays][concept-arrays] concept never ends on such a table: the program has to keep the count itself.

A value in a table can be anything, also an array, another table, or a record of the [Defined Data Types][concept-defined-data-types] concept, which is how SNOBOL4 programs build up larger structures.
On this track a solution cannot leave a table in `result`: the tests compare numbers and strings only.

[concept-indirection]: /tracks/snobol4/concepts/indirection
[concept-arrays]: /tracks/snobol4/concepts/arrays
[concept-defined-data-types]: /tracks/snobol4/concepts/defined-data-types
[tables-counting]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/tables-counting-light.svg
[tables-counting-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/tables-counting-light.svg#f0
