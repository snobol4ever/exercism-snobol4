# About

A statement that fails is an everyday thing in SNOBOL4: a pattern is not found, a comparison does not hold, a guard keeps a value back.
An error is something else.
It is what happens when a statement asks for something that cannot be done at all, such as arithmetic with a word, a division by zero, or a call of a function that does not exist.

## What an error looks like

An error stops the program, with a message.
Here twelve points are to be shared among the players of a game, and nobody has come.

```snobol4
*  Sharing out the points
  points = 12
  players = 0
  OUTPUT = 'Each player gets ' points / players
  OUTPUT = 'Next round.'
```

```text
prog.sno:4: Error 2 in statement 3 at level 0
Error in arithmetic operation
```

The first line of the message says where and what.

- `prog.sno:4` is the name of the file and the number of the line.
- `Error 2` is the number of the error, and the second line of the message is its text.
- `statement 3` counts statements, not lines.
  A comment line is not a statement, a continuation line belongs to the statement it continues, and an empty line is a statement of its own.
- `level 0` is the main program.
  Inside a function the level is the number of calls that are under way.

That is the message of a program that is run by itself.
A solution on this track runs as a part of the test program, and the statement number then counts the statements of the tests as well.
On the website the message names your file and your line, and the tests after it are run all the same.
On your own computer it names `test.sno:14`, the line of the tests that takes your solution in, whichever line of yours is at fault, and the run ends there.

## Failure or error

It is not always plain which things fail and which are errors.
As a rule, a question that has the answer no is a failure, and a request that makes no sense is an error.

| A failure | An error |
| --- | --- |
| `GT(players, 0)` when there are no players | `points / players` when there are no players |
| `INTEGER('twelve')`, which asks whether it is a whole number | `'twelve' + 1`, which needs a number |
| a pattern that does not match | a pattern match with a table as its subject |
| `squares[11]` in an array of ten elements | `squares[11]` when `squares` is a number |
| reading `INPUT` at the end of the data | a call of a function that is not defined |

The lower rows draw on other concepts: [Pattern Matching][concept-pattern-matching], [Arrays][concept-arrays], [Input and Output][concept-input-output], and [Functions][concept-functions].

The rule has exceptions, and they lean towards failure.
`SUBSTR('HOP', 4, 1)` and `DUPL('HOP', -1)` ask for something that makes no sense, and they only fail.

## The errors you will meet

| Number | Text | A statement that causes it |
| --- | --- | --- |
| `1` | `Illegal data type` | `'twelve' + 1` |
| `2` | `Error in arithmetic operation` | `12 / 0`, or `REMDR(12, 0)` |
| `3` | `Erroneous array or table reference` | `points[1]` when `points` is a number |
| `4` | `Null string in illegal context` | `$name` when `name` holds the null string |
| `5` | `Undefined function or operation` | a call of a function that was never defined, or a misspelled name |
| `6` | `Erroneous prototype` | `DEFINE('count(round, move)')`, with a blank in the string |
| `14` | `Negative number in illegal context` | `LEN(-1)` |
| `18` | `Return from level zero` | the program ran into the body of a function |
| `21` | `Stack overflow` | a function that calls itself without end |
| `22` | `Limit on statement execution exceeded` | a loop that ran into `&STLIMIT` |
| `24` | `Undefined or erroneous goto` | a goto to a label that does not exist |

A whole number that grows too large is no error in CSNOBOL4: `9223372036854775807 + 1` gives a negative number without a word.
A real number that grows too large is error 2.
A power is in between: `2 ** 63` is error 2, and so are most powers that are too large, but `2 ** 64` gives 0 without a word.

## Ask first

The best way to deal with an error is not to cause it.
A predicate asks, and the failure of a predicate is easy to handle.

```snobol4
  players = 'three'
  (INTEGER(players) GT(players, 0))  :S(share)
  OUTPUT = 'How many is ' players '?'  :(over)
share  OUTPUT = 'Each player gets ' 12 / players
over
```

```text
How many is three?
```

The test asks two things, and the second is asked only when the first holds.
It is needed because the null string passes `INTEGER`: it counts as 0, and a variable that was never given a value would get through to the division.

Asking has a second use.
It finds what you do not want, where the interpreter sees nothing wrong.
SNOBOL4 is content to divide 12 by `'2.5'`, but a game has no two and a half players, and only `INTEGER('2.5')`, which fails, will tell you.

## Turning an error into a failure

Some trouble cannot be asked about beforehand.
`2 ** 62` is a number, and `2 ** 63` is an error, because it is too large for the machine: no predicate tells the two apart before the power is worked out.
Other trouble would take a question for every way in which a statement can go wrong.
For that there is `&ERRLIMIT`.
It is a keyword: a name that starts with `&`, for a value that SNOBOL4 itself keeps.
It holds the number of errors that the program may survive.
It starts at 0, which is why the first error is the end.
While it is above 0, an error makes its statement fail, and takes 1 off the number.

```snobol4
  &ERRLIMIT = 1
  share = 12 / 0  :S(shared)
  OUTPUT = 'That cannot be shared.'
shared
```

```text
That cannot be shared.
```

The statement failed, so nothing was assigned to `share`, and the goto took the program on.

[![With &ERRLIMIT at 1, the division by zero does not end the program: the statement fails, 1 is taken off &ERRLIMIT, and the program goes on with the next line.][errors-limit]][errors-limit-steps]

## Finding out what went wrong

Two keywords tell what the last error was.
`&ERRTYPE` holds its number, and `&ERRTEXT` holds its text.

```snobol4
  &ERRLIMIT = 2
  share = 12 / 0
  OUTPUT = 'Error ' &ERRTYPE ': ' &ERRTEXT
  share = 'twelve' / 3
  OUTPUT = 'Error ' &ERRTYPE ': ' &ERRTEXT
```

```text
Error 2: Error in arithmetic operation
Error 1: Illegal data type
```

They tell what the last error was, and not whether there was one.
`&ERRTYPE` is never cleared: it keeps its number until the next error, through every statement that works and every statement that fails in the ordinary way.
A program cannot clear it either, because an assignment to `&ERRTYPE` is itself an error.

```snobol4
  &ERRLIMIT = 1
  share = 12 / 0
  OUTPUT = 'After the error: ' &ERRTYPE
  share = 12 / 4
  OUTPUT = 'After a division that worked: ' &ERRTYPE
  share = GT(share, 5) share - 5
  OUTPUT = 'After an ordinary failure: ' &ERRTYPE
```

```text
After the error: 2
After a division that worked: 2
After an ordinary failure: 2
```

So look at `&ERRTYPE` only on the failure path of a statement that can fail in no other way than by an error.
On this track the number even lasts from one test to the next.
The one sure sign of an error in the last statement is `&ERRLIMIT` itself, which has gone down by 1.

## Putting the limit back

A limit that is still above 0 when the risky statement is over turns the next error into a failure too, wherever it happens.
A mistake somewhere else then passes without a word.
In this program the division goes well, so the limit is still 1 when a misspelled `REMDR` is called.

```snobol4
  &ERRLIMIT = 1
  share = 12 / 4
  OUTPUT = 'Each player gets ' share
  OUTPUT = 'Left over: ' REMDER(12, 4)
  OUTPUT = 'Done.'
```

```text
Each player gets 3
Done.
```

A whole line of output is missing, and nothing says why.
So set `&ERRLIMIT` on the line before the statement that may go wrong, and set it back to 0 after it, on every path.

```snobol4
  &ERRLIMIT = 1
  share = 12 / 4  :F(off)
  OUTPUT = 'Each player gets ' share
off  &ERRLIMIT = 0
```

```text
Each player gets 3
```

## A handler for errors

The function `SETEXIT` names a label that the program goes to when an error happens, as long as `&ERRLIMIT` is above 0.
The statements at that label are the handler.
The dot in front of the label's name gives the name itself to `SETEXIT`, where the plain word would give the value of a variable; the [Indirection][concept-indirection] concept has more about it.

```snobol4
  &ERRLIMIT = 5
  SETEXIT(.oops)
  share = 12 / 0
  OUTPUT = 'The program goes on.'  :(over)
oops  OUTPUT = 'Line ' &LASTLINE ': ' &ERRTEXT
  SETEXIT(.oops)  :(CONTINUE)
over  SETEXIT()
  &ERRLIMIT = 0
```

```text
Line 3: Error in arithmetic operation
The program goes on.
```

`&LASTLINE` is the line of the statement that ran before the one that reads the keyword, and `&LASTNO` is the number of that statement.
In the first statement of a handler they point at the statement that had the error, so read them there and nowhere later.

A handler has two ways out.
The goto `:(CONTINUE)` goes back to the statement that had the error and lets it fail.
The goto `:(ABORT)` gives up: the program stops with the usual message, as if there had been no handler.

A handler is used up by one error, so it calls `SETEXIT` again when it should catch the next one as well.
`SETEXIT()` with no argument takes the handler away.

## Errors that cannot be turned

Some errors end the program whatever the limit is.

- A statement that cannot be compiled is found before the program starts, and then nothing runs at all.
- A goto to a label that does not exist (error 24) ends the program.
- So do a run into the body of a function (18), a function that calls itself without end (21), a loop that reaches `&STLIMIT` (22), and a built-in function that is called with too many arguments.
- A program that has used up its storage has nothing left to go on with.

## Turning a failure into an error

The opposite is useful too.
A statement that fails where nobody expected it gives no message, and the program runs on with a value missing.
A goto to a label that does not exist, on a statement that must not fail, stops the program at that statement.

```snobol4
  players = 0
  share = GT(players, 0) 12 / players  :F(error)
  OUTPUT = 'Each player gets ' share
```

```text
prog.sno:2: Error 24 in statement 2 at level 0
Undefined or erroneous goto
```

No line in the program has the label `error`, and that is the point: the message names the line where the statement failed.
Without the goto, the guard would fail in silence, and the last line would print a share of nothing.

## On this track

The tests run your solution once for each test.
On the website, when an error stops a run, that test is reported with the message of the error and the line of your file, and the tests after it are run again by themselves.
So an error costs you one test there and not the rest.
On your own computer the run ends at the first error, and the tests after it are not shown.

[concept-pattern-matching]: /tracks/snobol4/concepts/pattern-matching
[concept-arrays]: /tracks/snobol4/concepts/arrays
[concept-input-output]: /tracks/snobol4/concepts/input-output
[concept-functions]: /tracks/snobol4/concepts/functions
[concept-indirection]: /tracks/snobol4/concepts/indirection
[errors-limit]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/errors-limit-light.svg
[errors-limit-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/errors-limit-light.svg#f0
