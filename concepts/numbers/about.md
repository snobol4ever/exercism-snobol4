# About

SNOBOL4 has two kinds of numbers: integers, which are whole numbers, and reals, which have a fraction.
Most of the numbers in a SNOBOL4 program count characters, so integers do most of the work.

## Integers

An integer is written with digits.
CSNOBOL4 keeps an integer in 64 bits, so the largest one is 9223372036854775807.
A sum or a product that grows beyond it wraps around to a negative number, and gives no error.

| Operator | Meaning |
| --- | --- |
| `a + b` | sum |
| `a - b` | difference |
| `a * b` | product |
| `a / b` | quotient |
| `a ** b` | `a` to the power `b` |
| `-a` | `a` with its sign changed |

Powers are done first, then multiplication, then division, then addition and subtraction.
Parentheses change that order.

```snobol4
  OUTPUT = 2 + 3 * 4
  OUTPUT = (2 + 3) * 4
  OUTPUT = 2 * 3 ** 2
```

```text
14
20
18
```

## Multiplication comes before division

In most languages, and at school, `12 / 2 * 3` is half of twelve, times three.
In SNOBOL4 the multiplication is done first, so it is twelve divided by six.

```snobol4
  OUTPUT = 12 / 2 * 3
  OUTPUT = (12 / 2) * 3
  OUTPUT = 12 * 3 / 2
```

```text
2
18
18
```

When a division has to come first, put it in parentheses.

Operators of the same kind are done from left to right, except `**`, which is done from right to left.

```snobol4
  OUTPUT = 24 / 4 / 2
  OUTPUT = 2 ** 3 ** 2
```

```text
3
512
```

An operator between two values needs a blank on each side.
A `-` that belongs to one value is written against it, and it is applied before any other operator.

```snobol4
  debt = 3
  OUTPUT = -debt ** 2
  OUTPUT = -(debt ** 2)
```

```text
9
-9
```

## Dividing integers

Dividing one integer by another gives an integer.
The fraction is dropped, so the result is rounded toward zero, for negative numbers too.
The function `REMDR` gives what is left over, with the sign of the number that was divided.
It takes integers only.

To round a division up instead, add one less than the divisor before you divide.

```snobol4
  players = 17
  OUTPUT = players / 5 ' full teams'
  OUTPUT = REMDR(players, 5) ' players left over'
  OUTPUT = (players + 4) / 5 ' teams when nobody is left out'
  OUTPUT = -17 / 5
  OUTPUT = REMDR(-17, 5)
```

```text
3 full teams
2 players left over
4 teams when nobody is left out
-3
-2
```

A quotient and a remainder belong together: 135 minutes are 2 hours and 15 minutes.

```snobol4
  minutes = 135
  OUTPUT = minutes / 60 ' h ' REMDR(minutes, 60) ' min'
```

```text
2 h 15 min
```

Dividing by zero is an error that stops the program.

## Reals

A real is written with a decimal point, and with at least one digit in front of the point: `2.5` or `0.75`, never `.75`.
It can also have a power of ten after an `e`: `1.5e3` is 1500.
When either side of an operator is a real, the result is a real.

```snobol4
  points = 30
  rounds = 4
  OUTPUT = points / rounds
  OUTPUT = points / 4.0
  OUTPUT = 2 ** 0.5
```

```text
7
7.5
1.4142135623731
```

A real with no fraction is printed with its decimal point and nothing after it, such as `3.`, so that you can tell it from an integer.

Reals are kept in binary, as in most languages, so some of them are a little off.

```snobol4
  OUTPUT = 0.1 + 0.2
  OUTPUT = EQ(0.1 + 0.2, 0.3) 'equal'
  OUTPUT = CONVERT(0.29 * 100, 'INTEGER')
```

```text
0.3
28
```

The sum prints as 0.3 and is still not equal to 0.3, and 29 cents have become 28.
So do not test two reals with `EQ`, and count money and characters with integers.

## Converting

`CONVERT(x, 'INTEGER')` turns a real into an integer by dropping its fraction, and `CONVERT(x, 'REAL')` turns an integer into a real.
To round to the nearest integer, add a half first, for a positive number.

```snobol4
  points = 30
  rounds = 4
  OUTPUT = CONVERT(points, 'REAL') / rounds
  OUTPUT = CONVERT(7.5, 'INTEGER')
  OUTPUT = CONVERT(7.5 + 0.5, 'INTEGER')
  OUTPUT = CONVERT(0.29 * 100 + 0.5, 'INTEGER')
```

```text
7.5
7
8
29
```

`CONVERT` fails when it cannot do what it is asked, as with `CONVERT('hop', 'INTEGER')`.
That is a failure and not an error: the statement is given up, and the program goes on.

CSNOBOL4 has more functions for reals, among them `SQRT`, `EXP`, `LOG`, `SIN`, `COS`, and `CHOP`, which drops the fraction of a real and leaves it a real.

## Numbers and strings

A number that is joined to a string becomes a string.
A string that reads as a number can be used as one, and the null string counts as 0.
The result of arithmetic is always a number, even when it started as strings.
The function `DATATYPE` tells which kind a value is.

```snobol4
  OUTPUT = CONVERT(7.5, 'INTEGER') ' points a round'
  OUTPUT = '12' * 2
  OUTPUT = never_set + 5
  OUTPUT = DATATYPE(7) ' ' DATATYPE(7.5) ' ' DATATYPE('12') ' ' DATATYPE('12' * 2)
```

```text
7 points a round
24
5
INTEGER REAL STRING INTEGER
```

A string reads as a number when it holds digits, with a sign in front if it has one, and a decimal point for a real.
Blanks in front are allowed, and blanks behind are not.
Any other string in a sum is an error that stops the program, with the message `Illegal data type`.

The predicate `INTEGER` is the way to ask first: it succeeds for an integer, and for a string that reads as one.

```snobol4
  OUTPUT = INTEGER('12') '12 reads as an integer'
  OUTPUT = INTEGER('7.5') '7.5 reads as an integer'
  OUTPUT = INTEGER('twelve') 'twelve reads as an integer'
```

```text
12 reads as an integer
```

## Counting characters

The function `SIZE` gives the number of characters in a string.
With it, arithmetic can lay out text: this statement works out how many places are left beside a word.

```snobol4
  word = 'hopscotch'
  OUTPUT = 20 - SIZE(word) ' places are left on a line of 20'
```

```text
11 places are left on a line of 20
```

The [Strings][concept-strings] concept has the other functions for strings.

## On this track

The tests of this track take an integer or a string in `result`.
A real there stops them: on your own computer with `Undefined or erroneous goto` at a line of `lib/cmprep.sno`, on the website with a message that names `RESULT`.
So turn a real answer into an integer with `CONVERT`, or join it to a string, before you leave it there.

[concept-strings]: /tracks/snobol4/concepts/strings
