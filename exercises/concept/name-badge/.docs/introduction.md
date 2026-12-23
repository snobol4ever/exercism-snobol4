# Introduction

## Null String

The null string is the string with no characters in it.
Most languages keep a string with no characters apart from "no value at all", and have a word such as `null` or `nil` for the second.
SNOBOL4 has only the null string, and it turns up everywhere: it is what a variable holds before anything is assigned to it, what an argument is when the call leaves it out, and what a test gives back when it succeeds.

### Building a string from nothing

A variable that was never set holds the null string, and an assignment with nothing after the `=` puts it back.
In a concatenation the null string adds nothing, so a string can be built up piece by piece, with the null string as its beginning.

```snobol4
  round =
  round = round 'HOP '
  round = round 'SKIP '
  round = round 'JUMP'
  OUTPUT = round
```

```text
HOP SKIP JUMP
```

The first statement looks as if it could be left out, and in a program that runs once it could.
On this track your statements run once for each test, and a variable keeps what the test before left in it.
So begin a string that you build up with a statement like `round =`.

### Asking whether a value is there

When a call leaves an argument out, the function gets the null string in its place.
So `IDENT` and `DIFFER` with one argument compare it with the null string: `IDENT(x)` succeeds when `x` is the null string, and `DIFFER(x)` succeeds when it is anything else.

```snobol4
  nickname =
  OUTPUT = IDENT(nickname) 'No nickname.'
  nickname = 'Bea'
  OUTPUT = DIFFER(nickname) 'Call me ' nickname '.'
```

```text
No nickname.
Call me Bea.
```

On a line of their own, with a goto, they choose between two stretches of a program.

```snobol4
  partner =
  IDENT(partner)  :S(alone)
  OUTPUT = 'Ada plays with ' partner '.'  :(played)
alone  OUTPUT = 'Ada plays alone.'
played
```

```text
Ada plays alone.
```

### Null is not 0, and not a blank

The null string is not the string `'0'`, not the number 0, and not a blank.
`IDENT` and `DIFFER` keep them all apart, and so does `SIZE`.
Only arithmetic and the predicates for numbers take the null string for 0: `EQ` and its relatives, and `INTEGER`, which succeeds for the null string.

```snobol4
  OUTPUT = SIZE('') ' ' SIZE('0') ' ' SIZE(' ')
  OUTPUT = DIFFER(0) 'The number 0 is not null.'
  OUTPUT = DIFFER(' ') 'A blank is not null.'
  OUTPUT = EQ('', 0) 'But to EQ the null string is 0.'
```

```text
0 1 1
The number 0 is not null.
A blank is not null.
But to EQ the null string is 0.
```

So a test with `EQ` or `INTEGER` cannot tell a missing number from a 0.
When that difference matters, ask with `IDENT` or `DIFFER`.

### A value that is there only sometimes

A test that succeeds gives back the null string, and a test that fails makes its whole statement fail.
A test in front of a value therefore decides whether the statement happens at all, and adds nothing to the value when it does.
Two short statements that are written again and again in SNOBOL4 rest on this.

The first gives a variable a value only when it has none.

```snobol4
  drink =
  drink = IDENT(drink) 'water'
  OUTPUT = drink
  drink = IDENT(drink) 'tea'
  OUTPUT = drink
```

```text
water
water
```

The second adds a piece to a string only when there is a piece to add.
Joining three names with blanks goes wrong when the one in the middle is missing, as the first line of output shows.

```snobol4
  first = 'Ada'
  middle =
  last = 'Lovelace'
  OUTPUT = first ' ' middle ' ' last
  name = first
  name = DIFFER(middle) name ' ' middle
  name = DIFFER(last) name ' ' last
  OUTPUT = name
```

```text
Ada  Lovelace
Ada Lovelace
```

The statement for the middle name failed, so `name` was left as it was, and no second blank got into it.

[![The statement for the middle name fails, because middle is the null string, and name is left as it was. The statement for the last name succeeds and adds a blank and the name.][null-string-name]][null-string-name-steps]

[null-string-name]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/null-string-name-light.svg
[null-string-name-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/null-string-name-light.svg#f0
