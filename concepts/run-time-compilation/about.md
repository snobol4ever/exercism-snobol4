# About

A SNOBOL4 program can compile new pieces of SNOBOL4 while it is running, and run them.
`EVAL` does this for an expression, and `CODE` for whole statements.

## EVAL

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

## A pattern from text

The value of an expression can be of any kind, and so can the value that `EVAL` gives.
When the text describes a pattern, `EVAL` gives the pattern, ready to be matched.

```snobol4
  typed = "('H' | 'L') ('O' | 'OO') ('P' | 'PS')"
  word = EVAL(typed)
  'HULA HOOPS' ? word . found
  OUTPUT = found
  'GALLOPS' ? word . found
  OUTPUT = found
```

```text
HOOP
LOP
```

A program that is written this way can look for things that nobody had thought of when it was written.
Few languages can do the like: here the whole language of patterns is there to be typed in.

## When EVAL fails, and when it does not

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

A blank on one side only is worse than none.
`2 *hop` can be read: it is the number 2 joined to `*hop`, an expression that is kept for later, and `EVAL` gives a pattern where a number was meant, without failing.

When `EVAL` fails in an assignment, the variable on the left keeps the value that it had, so give it its first value in the statement before.

An error is not a failure.
An expression that divides by zero, or that calls a function that does not exist, stops the program when `EVAL` works it out, as it would anywhere else: `EVAL('8 / 0')` ends with the error `Error in arithmetic operation`.
A test in front of the division keeps it from being reached: `EVAL('GT(n, 0) 8 / n')` fails when `n` is 0, and a failure can be dealt with.

## EVAL in a replacement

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
A loop that fills in many pieces this way stops at the first piece that fails, so such a loop finds the piece in one statement and works it out in the next.

## CODE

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

This is how the tests of this track run your solution: they read your file into a string, hand the string to `CODE`, and go to the result with a direct goto for every test.

## The blanks in the string

A statement in the string starts at its first character, and the first character is where a label would be.
So a statement without a label needs a blank in front of it, also the first one, and so does each statement after a semicolon.
`CODE('ada = 12')` fails: `ada` is taken for a label, and what is left, `= 12`, is not a statement.

`CODE` fails when one of the statements cannot be compiled.
The keyword `&ERRTEXT` then holds the message of the compiler, which says what was wrong.

```snobol4
  game = CODE('ada = 12')  :S(skip)
  OUTPUT = &ERRTEXT
skip
```

```text
Erroneous subject
```

## Labels in new code

A statement in the string for `CODE` may have a label.
The label then belongs to the program like any other, and an ordinary goto reaches it.

When the program already had that label, a goto to it now reaches the new statement.
Nothing is replaced, though.
The old statement is still where it was, and the program runs it whenever it comes to it from the statement above.

```snobol4
  round = 0
top  round = round + 1
  OUTPUT = 'Round ' round
shout  OUTPUT = 'Hop!'
  GT(round, 1)  :S(over)
  CODE("shout OUTPUT = 'Jump!'; :(top)")
  :(shout)
over
```

```text
Round 1
Hop!
Jump!
Round 2
Hop!
```

In round 1 the goto `:(shout)` reaches the new statement, which prints `Jump!`.
In round 2 the program comes down from `top` into the old one, which still prints `Hop!`.
A program that changes its own labels is hard to follow, so keep this for the few cases that need it.

## Compile once, run often

Compiling takes time.
When the same statements are to run many times, call `CODE` once, keep the result, and go to it as often as needed.

For an expression, `CONVERT(text, 'EXPRESSION')` does the compiling without the working out.
It gives a value that `EVAL` takes in place of a string, and works out again each time, several times as fast as it works out the string.
It is the kind of value that the `*` of the [Deferred Evaluation][concept-deferred-evaluation] concept makes from an expression in the program.

```snobol4
  hop = 1
  jump = 3
  typed = '2 * hop + jump'
  rule = CONVERT(typed, 'EXPRESSION')  :F(skip)
  OUTPUT = EVAL(rule)
  jump = 6
  OUTPUT = EVAL(rule)
skip  rule = CONVERT('2 * hop +', 'EXPRESSION')  :S(over)
  OUTPUT = 'That is not a sum, and nothing was worked out.'
over
```

```text
5
8
That is not a sum, and nothing was worked out.
```

The conversion fails for text that cannot be read, so it is also a way to check an expression without working it out.

## Text from outside

`EVAL` and `CODE` do whatever the text says.
The text can call any function, and it can change any variable: an expression may hold an assignment, so `EVAL('hop = 5')` gives 5 and leaves 5 in `hop`.
Evaluate only text that you can trust, or check it first with a pattern that lets through nothing but what you expect.

This pattern lets through digits, blanks, parentheses, and three operators.

```snobol4
  typed = '(4 + 5) * 2'
  typed ? POS(0) SPAN(&DIGITS ' +-*()') RPOS(0)  :F(skip)
  OUTPUT = EVAL(typed)
skip
```

```text
18
```

No name and no function can pass it.
The `/` is left out on purpose: with it, `8 / 0` would pass the check and stop the program in the next statement.

## Do not use the string again

Older versions of CSNOBOL4 change the string that they compile: the names in it are turned into capital letters, in the string itself.
A program that still needs the text afterwards, to print it for example, should hand `EVAL` or `CODE` a copy and keep the original.
Joining a blank to the text makes a copy, and the blank does no harm: `EVAL(text ' ')`.

[concept-deferred-evaluation]: /tracks/snobol4/concepts/deferred-evaluation
