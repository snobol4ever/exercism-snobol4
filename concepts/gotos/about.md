# About

SNOBOL4 has no `if`, no `else`, and no `while`.
The program runs from one statement to the next, unless a statement says where to go instead.
It says so with a goto.
A guard, the subject of the last concept, chooses between values; a goto chooses between stretches of program, and every loop is built from one.

## Labels

A label is a name for a line.
It starts in the first column, and the statement follows after at least one blank.
A line may hold a label and nothing else.

Spell a label like a variable: a letter first, and then letters, digits, `_`, and `.`.
The label field itself would take other characters, but a goto can name only a label that is spelled this way.

A label is not a variable: the same name can be both, and the two have nothing to do with each other.
Each label can be given to one line only.

## Gotos

A goto comes at the end of a statement, after a blank and a colon.
It names the label to go to, and it can depend on whether the statement succeeded.

| Goto | The program goes to the label |
| --- | --- |
| `:(label)` | always |
| `:S(label)` | when the statement succeeds |
| `:F(label)` | when the statement fails |
| `:S(here)F(there)` | `here` on success and `there` on failure |

When a statement has no goto, or its goto does not apply, the program goes on with the next line.

Three small rules:

- The blank in front of the colon is required, and there is no blank between `S` or `F` and its parenthesis.
- The two letters may come in either order: `:F(there)S(here)` means the same as the last row of the table.
- A goto can stand on a line with nothing in front of it but the blanks.
  The first line of every stub on this track is such a line.

## Choosing between two paths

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

A label does not stop the program, and it does not start a block.
After the statement at `hop`, the program runs on into `over`.
That is why the path of the miss ends with `:(over)`: without it, the program would run on into `hop`, and Ada would lose her turn and hop all the same.

## A guard or a goto

A guard chooses a value.
A goto chooses what the program does next.

When one value is all that differs, the guard of the last concept is the shorter way.

```snobol4
  square = 12
  call = 'in'
  call = GT(square, 10) 'out'
  OUTPUT = 'The stone is ' call '.'
```

```text
The stone is out.
```

When the choice decides which statements run, use a goto.
The test is made once, and each path is written out in full, however long it is.
With guards, every statement of a path would have to repeat the test, and the statements of the other path would have to repeat its opposite.

## Any statement can steer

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

This is the usual way in SNOBOL4.
The statement that does the work carries the goto, and a test on a line of its own is the special case of a statement that does nothing else.
Later concepts bring more statements that can fail: a [pattern match][concept-pattern-matching] that finds nothing, a [read][concept-input-output] at the end of the data, an [array][concept-arrays] that is asked for an element it does not have.
All of them steer the program in the same way.

## Both gotos on one statement

With a goto for success and a goto for failure, neither path is the next line, and the two paths can be written in either order.

```snobol4
  points = 9
  GE(points, 10)  :S(won)F(play)
play  OUTPUT = 'Ben plays on with ' points ' points.'  :(ended)
won  OUTPUT = 'Ben has won.'
ended
```

```text
Ben plays on with 9 points.
```

## Choosing among several paths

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

A goto may lead up the program as well as down it.
A goto that leads back up makes the statements in between run again, and that is a loop, the subject of the [Loops][concept-loops] concept.

## When a goto goes wrong

A goto to a label that does not exist is an error, and it stops the program.

```snobol4
  OUTPUT = 'Ada throws.'  :(hopp)
hop  OUTPUT = 'Ada hops.'
```

```text
Ada throws.
prog.sno:1: Error 24 in statement 1 at level 0
Undefined or erroneous goto
```

The message begins with the name of the file and the number of the line, and it does not name the label.
Look for a label that is spelled in two ways, or that does not start in the first column.
The mistake is found only when the goto is taken.
A misspelled label on a path that the program never takes stays hidden, so try every path.

In a solution on this track, the website gives the name of your file and the line of the goto.
On your own computer the message names a line of `test.sno`, the line that takes your solution in, whichever line of yours has the mistake.

The other mistakes are found before the program starts.
A statement such as `stones = 1:(over)`, with no blank in front of the colon, is refused with `Illegal character in element`.
A label that is used twice is refused with `Previously defined label`.

On this track that last message never comes.
The tests take your solution in as a part of their own program, and there the later label takes the place of the earlier one without a word.
A goto in one section then lands in another section, and the test fails with no message at all.
So give the labels of each section names that no other section uses, and change the labels of an example that you copy.

## A goto to a computed label

After a `$`, the goto takes the name of its label from a value.

```snobol4
  move = 'jump'  :($move)
hop  OUTPUT = 'One foot down.'  :(moved)
jump  OUTPUT = 'Both feet down.'
moved
```

```text
Both feet down.
```

This is what the first statement of every stub on this track does.
The tests put the name of a task in `property`, and `:($property)` goes to the section with that name.
When no label has the name, the result is the error shown above.
The [Indirection][concept-indirection] concept explains the `$`.

## The end

`END` is a label too.
It marks the last line of a program, and a program may stop early by going to it.

A solution on this track must never do that.
Your statements run as a part of the test program, so a goto to `END` ends the tests as well, before they have looked at your answer.
Go to a label of your own instead, such as the `done` at the bottom of each stub.

[concept-loops]: /tracks/snobol4/concepts/loops
[concept-pattern-matching]: /tracks/snobol4/concepts/pattern-matching
[concept-input-output]: /tracks/snobol4/concepts/input-output
[concept-arrays]: /tracks/snobol4/concepts/arrays
[concept-indirection]: /tracks/snobol4/concepts/indirection
[gotos-miss]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/gotos-miss-light.svg
[gotos-miss-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/gotos-miss-light.svg#f0
[gotos-hit]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/gotos-hit-light.svg
[gotos-hit-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/gotos-hit-light.svg#f0
[gotos-several-paths]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/gotos-several-paths-light.svg
[gotos-several-paths-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/gotos-several-paths-light.svg#f0
