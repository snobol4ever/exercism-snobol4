# Introduction

## Success and Failure

SNOBOL4 has no values for true and false.
Instead, every statement either succeeds or fails, and that is how a program asks a question.

### Predicates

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

`LE(square, 10)` asks whether `square` is less than or equal to 10.
It is, so the first `OUTPUT` statement printed two brackets with the null string between them.
`GT(square, 10)` asks whether `square` is greater than 10.
It is not, and the second `OUTPUT` statement printed nothing, not even the brackets.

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

Most of them have their opposite in the table: `LT` for `GE`, `NE` for `EQ`, `DIFFER` for `IDENT`.

Write the name of a function directly against its `(`.
With a blank between them, SNOBOL4 takes `LE` for a variable, and gives no error.

### A failure stops the statement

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
In the second `OUTPUT` statement the predicate fails, so nothing is printed at all.
A failure is not an error: there is no message, and the program goes on.

[![The second statement succeeds and prints its sentence. In the third the predicate fails, so the whole statement fails: it prints nothing, and the program goes on.][success-and-failure-guard]][success-and-failure-guard-steps]

In a flow diagram, a statement that has succeeded turns green, and one that has failed turns red.

A predicate written in front of a value is called a guard: the value gets through only if the guard succeeds.
The guard goes after the `=`, in front of the value.

### Success is not a value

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

### All of several tests

A stone can also fall short of the court, and then it lies at 0.
So the stone is in only when two tests hold.
Guards written side by side must all succeed.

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

### Any of several tests

The same question can be asked the other way round: the stone is out when either of two tests holds.
For a value that is wanted when any one of several tests holds, give each test a statement of its own.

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

### Numbers and strings

`EQ` and its five relatives compare numbers, and they first turn their arguments into numbers.
`IDENT` and `DIFFER` compare values as they are, and to them a number and a string are never the same value.

```snobol4
  OUTPUT = EQ(5, '5') 'EQ says: equal'
  OUTPUT = IDENT(5, '5') 'IDENT says: the same'
  OUTPUT = IDENT('hop', 'hop') 'IDENT says: the same word'
```

```text
EQ says: equal
IDENT says: the same word
```

So use `EQ` for numbers and `IDENT` for strings.
Giving `EQ` a string that is not a number is an error, and stops the program.

`LGT` compares strings letter by letter.
That is the order of the alphabet as long as both strings are written in the same case: every capital letter comes before every small one.

```snobol4
  OUTPUT = LGT('Ben', 'Ada') 'Ben comes after Ada.'
  OUTPUT = LGT('Ada', 'Cleo') 'Ada comes after Cleo.'
  OUTPUT = LGT('ada', 'Cleo') 'But ada comes after Cleo.'
```

```text
Ben comes after Ada.
But ada comes after Cleo.
```

[success-and-failure-guard]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/success-and-failure-guard-light.svg
[success-and-failure-guard-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/success-and-failure-guard-light.svg#f0
