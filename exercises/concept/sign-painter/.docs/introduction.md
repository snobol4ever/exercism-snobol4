# Introduction

## Numbers

SNOBOL4 has two kinds of numbers: integers, which are whole numbers, and reals, which have a fraction.
Most of the numbers in a SNOBOL4 program count characters, so integers do most of the work.

The function `SIZE` gives the number of characters in a string, and it is the one string function that this lesson uses.

```snobol4
  OUTPUT = SIZE('hop') + 1 + SIZE('scotch')
```

```text
10
```

### Multiplication comes before division

Multiplication is done first, then division, then addition and subtraction, and parentheses change that order.
In most languages, and at school, `12 / 2 * 3` is half of twelve, times three.
In SNOBOL4 the multiplication is done first, so it is twelve divided by six.

```snobol4
  OUTPUT = 2 + 3 * 4
  OUTPUT = 12 / 2 * 3
  OUTPUT = (12 / 2) * 3
```

```text
14
2
18
```

When a division has to come first, put it in parentheses.

### Dividing integers

Dividing one integer by another gives an integer.
The fraction is dropped, so the result is rounded toward zero.
The function `REMDR` gives what is left over.

To round a division up instead, add one less than the divisor before you divide.

```snobol4
  players = 17
  OUTPUT = players / 5 ' full teams'
  OUTPUT = REMDR(players, 5) ' players left over'
  OUTPUT = (players + 4) / 5 ' teams when nobody is left out'
```

```text
3 full teams
2 players left over
4 teams when nobody is left out
```

### Reals

A real is written with a decimal point, and with at least one digit in front of the point: `2.5` or `0.75`.
When either side of an operator is a real, the result is a real.

```snobol4
  points = 30
  rounds = 4
  OUTPUT = points / rounds
  OUTPUT = points / 4.0
```

```text
7
7.5
```

`CONVERT(x, 'INTEGER')` turns a real into an integer by dropping its fraction, and `CONVERT(x, 'REAL')` turns an integer into a real.

```snobol4
  points = 30
  rounds = 4
  OUTPUT = CONVERT(points, 'REAL') / rounds
  OUTPUT = CONVERT(7.5, 'INTEGER')
```

```text
7.5
7
```

### Numbers and strings

A number that is joined to a string becomes a string, and a string that reads as a number can be used as one.

```snobol4
  OUTPUT = CONVERT(7.5, 'INTEGER') ' points a round'
  OUTPUT = '12' * 2
```

```text
7 points a round
24
```

The tests of this track take an integer or a string in `result`.
A real there stops them: on your own computer with `Undefined or erroneous goto` at a line of `lib/cmprep.sno`, on the website with a message that names `RESULT`.
So turn a real answer into an integer with `CONVERT`, or join it to a string, before you leave it there.
