# Introduction

## Errors

A statement that fails is an everyday thing in SNOBOL4: a comparison does not hold, a guard keeps a value back.
An error is something else.
It is what happens when a statement asks for something that cannot be done at all, such as arithmetic with a word, or a division by zero.

### What an error looks like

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
- `statement 3` counts statements, not lines: the comment line is not a statement.
- `level 0` is the main program.

That is the message of a program that is run by itself.
A solution on this track runs as a part of the test program.
On the website the message names your file and your line, and the tests after it are run all the same.
On your own computer it names `test.sno:14`, the line of the tests that takes your solution in, whichever line of yours is at fault, and the run ends there.

### Failure or error

As a rule, a question that has the answer no is a failure, and a request that makes no sense is an error.

| A failure | An error |
| --- | --- |
| `GT(players, 0)` when there are no players | `points / players` when there are no players |
| `INTEGER('twelve')`, which asks whether it is a whole number | `'twelve' + 1`, which needs a number |
| `LT(3, 2)` | `LT('three', 2)` |

### Ask first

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

### Turning an error into a failure

Some trouble cannot be asked about beforehand.
`2 ** 62` is a number, and `2 ** 63` is an error, because it is too large for the machine: no predicate tells the two apart before the power is worked out.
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

### Finding out what went wrong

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
A program cannot clear it either.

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

### Putting the limit back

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
A statement `&ERRLIMIT = 0` at a label where the paths meet does that.

[errors-limit]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/errors-limit-light.svg
[errors-limit-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/errors-limit-light.svg#f0
