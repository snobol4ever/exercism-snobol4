# About

A loop is a goto that leads back up the program.
SNOBOL4 has no other kind of loop: you build each one from a label, a test, and a goto back.

## Counting

This loop runs three times.

```snobol4
  square = 0
hop  square = LT(square, 3) square + 1  :F(home)
  OUTPUT = 'Hop to square ' square  :(hop)
home  OUTPUT = 'Home.'
```

```text
Hop to square 1
Hop to square 2
Hop to square 3
Home.
```

[![The statement at hop counts a square for as long as its guard succeeds, and the goto on the line after it leads back. When square is 3 the guard fails, and the failure goto leaves the loop.][loops-counting]][loops-counting-steps]

The statement at `hop` does two jobs.
Its guard, `LT(square, 3)`, tests whether there is another square to hop to, and its assignment counts that square.
While the guard succeeds, the program goes on to the next line, and the goto `:(hop)` there closes the loop.
When `square` has reached 3 the guard fails, nothing is assigned, and `:F(home)` leaves the loop.

This one line, a guarded step with a goto for failure, is how SNOBOL4 programs count.

## The loop of one statement

When the step is all the work there is, the statement goes back to itself.
Here a sheet of paper is folded in half again and again, until it is at least 1000 layers thick.

```snobol4
  layers = 1
fold  layers = LT(layers, 1000) layers * 2  :S(fold)
  OUTPUT = layers
```

```text
1024
```

[![The statement at fold doubles layers and goes back to itself for as long as it succeeds. At 1024 its guard fails, and the program goes on with the next line.][loops-one-statement]][loops-one-statement-steps]

The goto names the statement's own label, and it is taken for as long as the statement succeeds.
When the statement fails, the program goes on with the next line.
A label and a variable may even have the same name, because the two have nothing to do with each other.

## Gathering a result

A loop often builds something up as it goes: a count, a sum, a string.
Give the variable its first value before the loop.
A string that is built up starts as the null string, and each time round a piece is joined to its end.

```snobol4
  square = 0
  court =
chalk  square = LT(square, 5) square + 1  :F(show)
  court = DIFFER(court) court ' '
  court = court square  :(chalk)
show  OUTPUT = '[' court ']'
```

```text
[1 2 3 4 5]
```

[![Each time round, a number is joined to the end of court. The statement that adds a blank fails the first time, when court is still the null string, and succeeds every time after that.][loops-gathering]][loops-gathering-steps]

The picture shows a string in quotes and a number without.
After the first time round, `court` is the number 1 and not the string `'1'`: joining the null string to a value gives that value back as it is.

Five numbers need four blanks.
The guard `DIFFER(court)` adds a blank only when something is there already, so no blank comes in front of the first number.
The brackets in the last line show that no blank is left at either end.

## Walking along a string

With `SUBSTR`, a counter can walk along a string, one character at a time.
This loop counts the moves of a round of hopscotch by looking for the blanks between them.

```snobol4
  round = 'HOP SKIP HOP JUMP HOP'
  place = 0
  moves = 1
look  place = LT(place, SIZE(round)) place + 1  :F(tell)
  moves = IDENT(SUBSTR(round, place, 1), ' ') moves + 1  :(look)
tell  OUTPUT = moves ' moves'
```

```text
5 moves
```

The second statement of the loop is a guarded assignment as well: it counts only when the character is a blank, and the goto is taken either way.
There is one move more than there are blanks, so the count starts at 1.

## Looping until something happens

A loop does not need a fixed number of turns.
Ben scores 7 points in every round, and the game is over when a player has 50.

```snobol4
  points = 0
  rounds = 0
play  points = LT(points, 50) points + 7  :F(report)
  rounds = rounds + 1  :(play)
report  OUTPUT = rounds ' rounds, ' points ' points'
```

```text
8 rounds, 56 points
```

The loop ends when its test fails, however many turns that takes.

## Where the test goes

The loops above test first, so they may run no times at all.
A loop that must run at least once has its test at the bottom, with the goto back on success.

```snobol4
  throw = 0
aim  throw = throw + 1
  OUTPUT = 'Throw ' throw
  LT(throw, 2)  :S(aim)
```

```text
Throw 1
Throw 2
```

## A loop that ends when its work fails

Many loops need no predicate at all, because the work itself fails when there is nothing left to do.
`SUBSTR` fails when it is asked for a character past the end of the string, so this walk along a word has no `LT` and no `SIZE` in it.

```snobol4
  word = 'HOPSCOTCH'
  place = 0
  spelled =
spell  place = place + 1
  spelled = spelled SUBSTR(word, place, 1) '.'  :S(spell)
  OUTPUT = spelled
```

```text
H.O.P.S.C.O.T.C.H.
```

The tenth time round there is no tenth letter.
`SUBSTR` fails, the whole statement fails with it, and the program goes on with the next line.

This is the loop that SNOBOL4 programs use most.
A pattern match that finds nothing more ends a loop in the same way: the [Replacement][concept-replacement] concept takes a string apart, piece by piece, with such a loop.
A read at the end of the data does too, and the [Input and Output][concept-input-output] concept reads a file with one.

## A loop inside a loop

The inner loop gets its first values inside the outer loop, so that it starts afresh each time round.

```snobol4
  row = 0
rows  row = LT(row, 3) row + 1  :F(finish)
  line = row ' times:'
  column = 0
cells  column = LT(column, 4) column + 1  :F(print)
  line = line ' ' row * column  :(cells)
print  OUTPUT = line  :(rows)
finish
```

```text
1 times: 1 2 3 4
2 times: 2 4 6 8
3 times: 3 6 9 12
```

## A loop that does not stop

A loop whose test never fails runs forever.
The usual causes are a counter that is not counted, and a goto to the wrong label.
In this program somebody left out the `+ 1`.

```snobol4
  &STLIMIT = 100
  square = 0
hop  square = LT(square, 3) square  :F(home)
  hops = hops + 1  :(hop)
home  OUTPUT = 'Home.'
```

```text
prog.sno:4: Error 22 in statement 4 at level 0
Limit on statement execution exceeded
```

The keyword `&STLIMIT` holds the number of statements that a program may run.
CSNOBOL4 starts with no limit at all: the keyword is then -1.
With a limit, the loop is stopped after 100 statements, and the message names a line inside it.

On the website, the tests of an exercise get 15 seconds together, and a loop that does not stop uses them all up.
The tests then say only that they were stopped.
On your own computer nothing stops it.
While you look for such a loop, make this the first line of your solution:

```snobol4
  &STLIMIT = &STCOUNT + 5000
```

`&STCOUNT` is the number of statements run so far, so every test gets 5000 statements of its own, and the loop is stopped with the error above.
The website names the line of the loop in your file, and goes on with the other tests.
On your own computer the message names a line of `test.sno`, the line that takes your solution in, and the run ends there: the loop is in the test after the last one that was printed.
The count includes the statements of the tests themselves.
Take a larger number when a right solution needs more, and take the line out again when the loop is mended.

## Labels and first values on this track

Each example of this lesson stands alone.
In a solution, the loops of all the sections are in one file, and every loop needs labels that no other section uses, or its goto lands in the other section without a word.
Start the labels of a section with the name of the section, such as `picture_next`, and change the labels of an example that you copy.

The tests run your solution once for each test, and the variables keep their values from one test to the next.
A loop must therefore begin by giving every variable that it counts or builds its first value: `square = 0` for a number, and `court =` for a string.
A solution that forgets this passes its first test and fails the ones after it.
The same holds for a variable that is assigned by a statement that can fail: after a failure it still has the value of the test before.

[concept-replacement]: /tracks/snobol4/concepts/replacement
[concept-input-output]: /tracks/snobol4/concepts/input-output
[loops-counting]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/loops-counting-light.svg
[loops-counting-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/loops-counting-light.svg#f0
[loops-one-statement]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/loops-one-statement-light.svg
[loops-one-statement-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/loops-one-statement-light.svg#f0
[loops-gathering]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/loops-gathering-light.svg
[loops-gathering-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/loops-gathering-light.svg#f0
