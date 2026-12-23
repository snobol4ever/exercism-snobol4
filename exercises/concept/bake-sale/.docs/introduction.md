# Introduction

## Tables

A table holds values, like an array, but its elements are not numbered.
Each value is kept under a key, and the key can be any value, most often a string.
A table has no fixed size: it grows as keys are added.

### Making and using a table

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

A key keeps its kind: the number `3` and the string `'3'` are two keys.
Digits that a pattern took out of a text are a string, so a table that was filled from a text does not answer to a number that is written in the program, as an array does.

### Keys that are not there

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

### Counting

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

### Going through a table

The last statement above had to know which keys to ask for.
The keys of a table have no numbers, so a counter cannot walk through it.
The function `SORT` turns a table into an array with a row for each key, in the order of the keys.
The array has two columns, the key in column 1 and the value in column 2, and an element of it is written with two numbers: the row, a comma, and the column.

```snobol4
  round = 'SKIP HOP JUMP HOP SKIP HOP '
  tally = TABLE()
next  round ? POS(0) BREAK(' ') . move ' ' =  :F(walk)
  tally[move] = tally[move] + 1  :(next)
walk  rows = SORT(tally)
  row = 0
print  row = row + 1
  OUTPUT = rows[row,1] ': ' rows[row,2]  :S(print)
```

```text
HOP: 3
JUMP: 1
SKIP: 2
```

The loop ends when `rows[row,1]` asks for a row that the array does not have.

`RSORT` sorts the other way round, and a second argument of `2` makes either function sort by the values instead of the keys.

`SORT` and `RSORT` fail when the table has no key with a value, because there is no array without rows.
The variable on the left then keeps what it held before, which on this track is the array of the test before, so give the statement a goto when the table may be empty.

[tables-counting]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/tables-counting-light.svg
[tables-counting-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/tables-counting-light.svg#f0
