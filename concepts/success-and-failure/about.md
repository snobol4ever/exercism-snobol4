# About

SNOBOL4 has no values for true and false, and no `if`.
Instead, every statement either succeeds or fails.
A program asks its questions by trying something and seeing whether it worked.

## Predicates

A predicate is a function that tests something.
When the test holds, the predicate succeeds and returns the null string.
When it does not hold, the predicate fails, and returns nothing at all.

In the examples of this lesson a stone has been thrown onto a hopscotch court of ten squares, and `square` is the number of the square it lies on.

```snobol4
  square = 7
  OUTPUT = '[' LE(square, 10) ']'
  OUTPUT = '[' GT(square, 10) ']'
```

```text
[]
```

The first `OUTPUT` statement printed two brackets with the null string between them.
The second `OUTPUT` statement printed nothing, not even the brackets.

| Predicate | Succeeds when |
| --- | --- |
| `EQ(a, b)` | the numbers `a` and `b` are equal |
| `NE(a, b)` | the numbers `a` and `b` are not equal |
| `LT(a, b)` | `a` is less than `b` |
| `LE(a, b)` | `a` is less than or equal to `b` |
| `GT(a, b)` | `a` is greater than `b` |
| `GE(a, b)` | `a` is greater than or equal to `b` |
| `IDENT(a, b)` | `a` and `b` are the same value, for example the same string |
| `DIFFER(a, b)` | `a` and `b` are not the same value |
| `LGT(a, b)` | the string `a` comes after the string `b` |
| `INTEGER(a)` | `a` is an integer, or a string that reads as one, such as `'12'` |

## A failure stops the statement

When any part of a statement fails, the whole statement is given up at once.
Nothing is assigned, and the program goes on with the next statement.

```snobol4
  square = 7
  OUTPUT = LE(square, 10) 'The stone is in.'
  OUTPUT = GT(square, 10) 'The stone is out.'
```

```text
The stone is in.
```

In the first `OUTPUT` statement the predicate succeeds and returns the null string.
The null string joined to the sentence is the sentence, and that is printed.
In the second `OUTPUT` statement the predicate fails, so nothing is printed, not even an empty line.

[![The second statement succeeds and prints its sentence. In the third the predicate fails, so the whole statement fails: it prints nothing, and the program goes on.][success-and-failure-guard]][success-and-failure-guard-steps]

In a flow diagram, a statement that has succeeded turns green, and one that has failed turns red.

A predicate written in front of a value is called a guard: the value gets through only if the guard succeeds.
Among strings that are joined, a guard can stand at any place, because the null string adds nothing wherever it stands.

```snobol4
  square = 7
  OUTPUT = 'Square ' square LE(square, 10) ' is on the court.'
  OUTPUT = 'Square ' square GT(square, 10) ' is not on the court.'
```

```text
Square 7 is on the court.
```

A failure is not an error.
No message is printed, and the program goes on.

## Where a guard goes

A guard goes after the `=`, and the name of a predicate stands directly against its `(`.
Two guards that are written wrong show why.
Neither of them gets a message.

```snobol4
  square = 7
  OUTPUT = GT (square, 10) 'out'
  call = 'in'
  call LE(square, 10) = 'out'
  OUTPUT = call
```

```text
7out
outin
```

With a blank behind it, `GT` is a variable.
It holds the null string, and what follows it in parentheses is joined to it.

In front of the `=`, a predicate is no guard: what stands there, behind the variable, is taken for a pattern, and the statement becomes a replacement.
The [Replacement][concept-replacement] concept tells what that is.

In a sum, write the guard first.
Arithmetic is done before concatenation, so a guard in the middle of a sum takes part in the sum as the null string, which counts as 0, and what is behind it is then joined to the result.
Here a throw that is in should earn 2 points.

```snobol4
  square = 7
  points = 15
  points = points + LE(square, 10) 2
  OUTPUT = points
  points = 15
  points = LE(square, 10) points + 2
  OUTPUT = points
```

```text
152
17
```

## Success is not a value

Success cannot be kept in a variable.
`call = LE(square, 10)` stores the null string when the test holds, and leaves `call` as it was when it does not.

A program that has to remember an answer stores a value of its own choosing.
Because a failed assignment leaves its variable alone, that takes two statements: the first one assigns the usual value, and the second one replaces it when its guard succeeds.

```snobol4
  square = 12
  call = 'in'
  call = GT(square, 10) 'out'
  OUTPUT = 'The stone is ' call '.'
```

```text
The stone is out.
```

## All of several tests

A stone can also fall short of the court, and then it lies at 0.
So the stone is in only when two tests hold.
Guards written side by side must all succeed, which gives you "and".

```snobol4
  square = 0
  call = 'out'
  call = GE(square, 1) LE(square, 10) 'in'
  OUTPUT = 'The stone is ' call '.'
```

```text
The stone is out.
```

The guards are tried from left to right, and the first one that fails ends the statement.
So a guard can keep the guards behind it out of trouble.

```snobol4
  square = 'seven'
  OUTPUT = INTEGER(square) LE(square, 10) 'in'
  OUTPUT = 'INTEGER failed first, so LE never saw the word.'
  OUTPUT = LE(square, 10) INTEGER(square) 'in'
```

```text
INTEGER failed first, so LE never saw the word.
prog.sno:4: Error 1 in statement 4 at level 0
Illegal data type
```

The last statement asks `LE` first, and a word in the place of a number is an error that stops the program.

## Any of several tests

The same question can be asked the other way round: the stone is out when either of two tests holds.
For "or", give each test a statement of its own.

```snobol4
  square = 12
  call = 'in'
  call = LT(square, 1) 'out'
  call = GT(square, 10) 'out'
  OUTPUT = 'The stone is ' call '.'
```

```text
The stone is out.
```

## The opposite of a test

Most predicates have an opposite of their own: `LT` for `GE`, `NE` for `EQ`, `DIFFER` for `IDENT`.
For the others there is `~`.
Written against a predicate, it turns the test around: it succeeds when the predicate fails, and fails when the predicate succeeds.
Like a predicate, it returns the null string when it succeeds.

```snobol4
  square = 'seven'
  OUTPUT = ~INTEGER(square) 'Please give the square as a number.'
```

```text
Please give the square as a number.
```

`~` can also stand against a group of guards in parentheses, and then it says "not all of these".
It must touch what it turns around: with a blank behind it, the program does not start.

## One value or the other

A pair of parentheses with a comma in it holds two expressions, or more, and its value is that of the first one that succeeds.
When all the expressions fail, the whole group fails.

```snobol4
  square = 12
  OUTPUT = 'The stone is ' (GT(square, 10) 'out', 'in') '.'
  OUTPUT = 'The throw was ' (LT(square, 1) 'too short', GT(square, 10) 'too long', 'good') '.'
```

```text
The stone is out.
The throw was too long.
```

CSNOBOL4 took this form from SPITBOL, another SNOBOL4 system.
The first SNOBOL4 did not have it.

## "Or" in one statement

Both `~` and the group with commas give a way to say "or" in one statement.
The stone is out unless it passes both tests for being in, and a group of predicates succeeds as soon as one of them does.

```snobol4
  square = 12
  OUTPUT = ~(GE(square, 1) LE(square, 10)) 'out'
  OUTPUT = (LT(square, 1), GT(square, 10)) 'out, said the other way'
```

```text
out
out, said the other way
```

## Numbers and strings

`EQ` and its five relatives compare numbers, and they first turn their arguments into numbers.
`IDENT` and `DIFFER` compare values as they are, and to them a number and a string are never the same value.

```snobol4
  OUTPUT = EQ('07', 7) 'EQ says: equal'
  OUTPUT = DIFFER('07', 7) 'DIFFER says: not the same'
  OUTPUT = DIFFER('7', 7) 'DIFFER says: these are not the same either'
  OUTPUT = IDENT('hop', 'hop') 'IDENT says: the same word'
```

```text
EQ says: equal
DIFFER says: not the same
DIFFER says: these are not the same either
IDENT says: the same word
```

So use `EQ` for numbers and `IDENT` for strings.
Giving `EQ` a string that is not a number is an error, and stops the program.

`LGT` compares strings letter by letter.
That is the order of the alphabet as long as both strings are written in the same case: every capital letter comes before every small one.
`LGT` takes numbers for strings too.

```snobol4
  OUTPUT = LGT('Ben', 'Ada') 'Ben comes after Ada.'
  OUTPUT = LGT('ada', 'Cleo') 'But ada comes after Cleo.'
  OUTPUT = GT(10, 9) '10 is the greater number.'
  OUTPUT = LGT(10, 9) '10 comes after 9 as a string.'
  OUTPUT = LGT(9, 10) '9 comes after 10 as a string.'
```

```text
Ben comes after Ada.
But ada comes after Cleo.
10 is the greater number.
9 comes after 10 as a string.
```

The [Strings][concept-strings] concept says more about the order that `LGT` goes by.

## What else can fail

Predicates are made to fail, but they are not the only things that do.
A function that cannot do what it is asked fails, a pattern match fails when the pattern is not found, and reading `INPUT` fails at the end of the data.
Each of those failures stops its statement in the same way.

A statement can also end with a goto that depends on whether it succeeded.
That is how SNOBOL4 makes its decisions and its loops, and it is the subject of the [Gotos][concept-gotos] concept.

[concept-gotos]: /tracks/snobol4/concepts/gotos
[concept-replacement]: /tracks/snobol4/concepts/replacement
[concept-strings]: /tracks/snobol4/concepts/strings
[success-and-failure-guard]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/success-and-failure-guard-light.svg
[success-and-failure-guard-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/success-and-failure-guard-light.svg#f0
