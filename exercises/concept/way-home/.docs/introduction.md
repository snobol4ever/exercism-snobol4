# Introduction

## Gotos

SNOBOL4 has no `if`, no `else`, and no `while`.
The program runs from one statement to the next, unless a statement says where to go instead.
It says so with a goto.

### Labels

A label is a name for a line.
It starts in the first column, and the statement follows after at least one blank.
A line may hold a label and nothing else.
Spell a label like a variable: a letter first, and then letters, digits, `_`, and `.`.
Give each label to one line only.

### Gotos

A goto comes at the end of a statement, after a blank and a colon.
It names the label to go to, and it can depend on whether the statement succeeded.

| Goto | The program goes to the label |
| --- | --- |
| `:(label)` | always |
| `:S(label)` | when the statement succeeds |
| `:F(label)` | when the statement fails |
| `:S(here)F(there)` | `here` on success and `there` on failure |

When a statement has no goto, or its goto does not apply, the program goes on with the next line.
A goto can also stand on a line with nothing in front of it but the blanks, as `:($property)` does at the top of every stub.

### Choosing between two paths

A predicate on a line of its own makes a test, and its goto makes the choice.
Several predicates side by side, in parentheses, make one test, and all of them must succeed.
In this game of hopscotch the court has the squares 1 to 10, and a stone has been thrown at square 12.

```snobol4
  square = 12
  (GE(square, 1) LE(square, 10))  :S(hop)
  OUTPUT = 'The stone flew past the court.'
  OUTPUT = 'Ada loses her turn.'  :(over)
hop  OUTPUT = 'Ada hops to square ' square '.'
over  OUTPUT = 'Ben is next.'
```

```text
The stone flew past the court.
Ada loses her turn.
Ben is next.
```

The test fails, so the program goes on with the next line, and runs the two statements for a throw that missed.

[![With the stone at square 12 the test fails, its goto does not apply, and the two statements for a throw that missed are run. The goto at the end of them leads over the statement at hop, to over.][gotos-miss]][gotos-miss-steps]

With `square = 7` the test succeeds: the program jumps over those two statements to `hop`, and prints `Ada hops to square 7.`

[![With the stone at square 7 the test succeeds, and its goto leads to hop, over the two statements for a throw that missed. From hop the program runs on into over.][gotos-hit]][gotos-hit-steps]

Either way it arrives at `over`.

A label does not stop the program.
After the statement at `hop`, the program runs on into `over`.
That is why the path of the miss ends with `:(over)`: without it, the program would run on into `hop`, and Ada would lose her turn and hop all the same.

### A guard or a goto

A guard chooses a value.
A goto chooses what the program does next.

The last concept called a stone `in` or `out` with a guard.
One value was all that differed there, and for that the guard is the shorter way.
When the choice decides which statements run, use a goto.
The test is made once, and each path is written out in full, however long it is.

### Any statement can steer

The goto looks at the whole statement, whatever the statement does.
An assignment with a guard both changes a variable and reports whether it did.

```snobol4
  stones = 1
  stones = GT(stones, 0) stones - 1  :F(empty)
  OUTPUT = 'Cleo throws. Stones left: ' stones  :(thrown)
empty  OUTPUT = 'Cleo has no stone to throw.'
thrown
```

```text
Cleo throws. Stones left: 0
```

Run it a second time with `stones = 0`: the guard fails, nothing is taken away, and the program goes to `empty`.

### Choosing among several paths

A row of tests, each with a goto, picks one path out of many.
What comes after the last test is the path for everything else.

```snobol4
  square = 3
  move = 'skip'
  IDENT(move, 'hop')  :S(do_hop)
  IDENT(move, 'skip')  :S(do_skip)
  OUTPUT = 'Nobody knows the move ' move '.'  :(lost)
do_hop  square = square + 1
  OUTPUT = 'One foot down.'  :(landed)
do_skip  square = square + 2
  OUTPUT = 'Over a square without touching it.'
landed  OUTPUT = 'Now on square ' square '.'
lost
```

```text
Over a square without touching it.
Now on square 5.
```

[![The first test fails and the program goes on to the second, which succeeds and leads to do_skip. The path of the skip needs no goto at its end: it runs on into landed.][gotos-several-paths]][gotos-several-paths-steps]

The paths for a hop and a skip meet at `landed`, and the third path goes past it to `lost`.
Paths can part and meet wherever there is a label.
The path at `do_skip` needs no goto at its end, because `landed` is the next line.

### Labels on this track

A goto to a label that does not exist stops the program with the error `Undefined or erroneous goto`.
The message does not name the label: look for one that is spelled in two ways, or that does not start in the first column.

Every label in a file must differ from every other.
A program that is run by itself is refused when a label is used twice.
A solution on this track is not: the later label takes the place of the earlier one without a word, and a goto in one section lands in another.
So give the labels of each section names that no other section uses, and change the labels of an example that you copy.

A solution must never go to `END`.
Your statements run as a part of the test program, and a goto to `END` ends the tests as well, with no word about your answer.
Go to `done`, the last label of every stub.

[gotos-miss]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/gotos-miss-light.svg
[gotos-miss-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/gotos-miss-light.svg#f0
[gotos-hit]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/gotos-hit-light.svg
[gotos-hit-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/gotos-hit-light.svg#f0
[gotos-several-paths]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/gotos-several-paths-light.svg
[gotos-several-paths-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/gotos-several-paths-light.svg#f0
