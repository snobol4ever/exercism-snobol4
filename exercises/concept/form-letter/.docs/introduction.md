# Introduction

## Run-Time Compilation

A SNOBOL4 program can compile new pieces of SNOBOL4 while it is running, and run them.
`EVAL` does this for an expression, and `CODE` for whole statements.

### EVAL

`EVAL` takes a string, reads it as an expression, and gives the value of that expression.

```snobol4
  OUTPUT = EVAL('2 + 3 * 4')
```

```text
14
```

The expression is worked out in the program as it stands at that moment, so it can use the variables and the functions of the program.
In a game of hopscotch a hop is worth 1 point, a skip 2, and a jump 3, and a round can be written down as a sum.

```snobol4
  hop = 1
  skip = 2
  jump = 3
  OUTPUT = EVAL('3 * hop + skip + jump')
  OUTPUT = EVAL("SIZE('hopscotch') - SIZE('hop')")
```

```text
8
6
```

So the text of a calculation does not have to be in the program.
It can be typed in by a person, or read from a file, or put together by the program itself.
The value can be of any kind that an expression can give: a number, a string, also a pattern.

### When EVAL fails, and when it does not

`EVAL` fails when its string cannot be read as an expression.
The text follows the rules of a program, so an operator needs a blank on each side: without the blanks, `2*hop` is not a sum.

`EVAL` also fails when the expression can be read, but fails when it is worked out, as a test does that does not hold.

A name that the program has never set is not a mistake.
It is a variable that holds the null string, which counts as 0 in a sum, so a name that is spelled wrong gives a wrong answer and no warning.

```snobol4
  hop = 1
  OUTPUT = EVAL('2*hop')  :S(next)
  OUTPUT = 'Without blanks it is not a sum.'
next  OUTPUT = EVAL("GT(hop, 5) 'a long hop'")  :S(last)
  OUTPUT = 'A test that fails makes EVAL fail.'
last  OUTPUT = EVAL('2 * hopp + 10')
```

```text
Without blanks it is not a sum.
A test that fails makes EVAL fail.
10
```

When `EVAL` fails in an assignment, the variable on the left keeps the value that it had, so give it its first value in the statement before.

An error is not a failure.
An expression that divides by zero, or that calls a function that does not exist, stops the program when `EVAL` works it out, as it would anywhere else: `EVAL('8 / 0')` ends with the error `Error in arithmetic operation`.

### EVAL in a replacement

The new piece of a replacement statement is worked out after the match has succeeded, so it can use what the pattern captured.
When what was captured is an expression, the new piece can be the `EVAL` of it.

```snobol4
  eggs = 12
  note = 'EACH OF THE FOUR CAKES TAKES {eggs / 4} EGGS.'
  note ? '{' BREAK('}') . inside '}' = EVAL(inside)
  OUTPUT = note
```

```text
EACH OF THE FOUR CAKES TAKES 3 EGGS.
```

When `EVAL` fails, the whole statement fails, and nothing is replaced.

### CODE

`CODE` takes a string of statements and compiles them.
The statements have semicolons between them, and each is written as it would be on a line of its own: with its label first, or with a blank where it has no label.

`CODE` gives the compiled statements back as a value, which is kept in a variable.
A goto with angle brackets, `:<variable>`, goes to them.
It is called a direct goto.

A game that was put away comes back as text: when it stopped, the program wrote down the statements that set its variables.

```snobol4
  saved = "ada = 12; ben = 9; turn = 'Cleo'"
  game = CODE(' ' saved '; :(resume)')
  :<game>
resume  OUTPUT = 'Ada ' ada ', Ben ' ben '. ' turn ' is next.'
```

```text
Ada 12, Ben 9. Cleo is next.
```

The string for `CODE` needs two things that the saved text does not have.
It needs a blank in front: a statement starts where its label would be, so without the blank `CODE` takes the first word, `ada`, for a label, and fails.
And the new statements have to say where the program goes on: here a goto to a label of the program is joined to their end.
Without it, the program would end where the new statements end.

`CODE` fails when one of the statements cannot be compiled.

This is how the tests of this track run your solution: they read your file into a string, hand the string to `CODE`, and go to the result with a direct goto for every test.
