# About

A pattern is a value, and it is built before it is used.
When a statement builds a pattern, every variable in it is looked up and every function in it is called there and then, and the pattern is made from the results.

A `*` in front of a variable, a function call, or an expression in parentheses puts that off.
The value is worked out later, at the moment the scanner reaches that part of the pattern, and again each time it reaches it.
This is called deferred evaluation.

## Later, not now

```snobol4
  move = 'HOP'
  now = move ' ' move
  later = *move ' ' *move
  move = 'SKIP'
  'HOP HOP SKIP SKIP' ? now . found
  OUTPUT = found
  'HOP HOP SKIP SKIP' ? later . found
  OUTPUT = found
```

```text
HOP HOP
SKIP SKIP
```

`now` was built when `move` was `HOP`, and it goes on looking for `HOP HOP`.
`later` looks at `move` when it is matched, and finds `SKIP`.

The star has a blank in front of it and none behind it.
With a blank on each side it is the sign for multiplying.

## A pattern built once

Building a pattern is work, and a pattern that is used in a loop should be built before the loop.
The star makes that possible when a part of the pattern changes from one turn to the next.

Here `where` is built once.
The loop takes one move after another off a list, as the [Replacement][concept-replacement] concept shows, and each time `*move` finds the move of that turn.
The `@place` in front of it, from the [Cursor Positions][concept-cursor-positions] concept, notes the cursor at which the move was found.

```snobol4
  where = @place *move
  round = 'GO HOP SKIP HOP JUMP HOME'
  moves = 'HOP,SKIP,JUMP,TWIRL,'
next  moves ? POS(0) BREAK(',') . move ',' =  :F(finished)
  round ? where  :F(next)
  OUTPUT = move ' first comes at cursor ' place  :(next)
finished
```

```text
HOP first comes at cursor 3
SKIP first comes at cursor 7
JUMP first comes at cursor 16
```

## Where the star may stand

Inside the parentheses of a pattern function, such as `LEN`, `TAB`, `POS`, `ANY`, `SPAN`, and `BREAK`, a star defers the argument.

```snobol4
  upto = POS(0) BREAK(*stop) . piece
  stop = 'S'
  'HOPSCOTCH' ? upto
  OUTPUT = piece
  stop = 'T'
  'HOPSCOTCH' ? upto
  OUTPUT = piece
```

```text
HOP
HOPSCO
```

No other function takes a deferred argument.
For those the star goes in front of the whole call: `*EQ(SIZE(try), 5)` is a test that the scanner makes when it gets there, and `EQ(SIZE(*try), 5)` is an error, `Illegal data type`.

## Using what the match has just found

A deferred variable can be one that the same match assigns, a little earlier in the pattern.
The assignment must be an immediate one, with `$`, so that the value is there in time.
A pattern can then ask for the same text a second time, which no pattern so far could do.

This statement finds a letter that is written double.

```snobol4
  'BALLOON' ? ANY(&UCASE) $ letter *letter  :F(skip)
  OUTPUT = 'Written double: ' letter
skip
```

```text
Written double: L
```

[![ANY takes a letter and letter is assigned at once; the bead *letter then asks for the same letter again. It fails after B and after A, and matches after the first L.][deferred-evaluation-double]][deferred-evaluation-double-steps]

`ANY` takes a letter, the `$` puts it into `letter` at once, and `*letter` asks for whatever `letter` holds at that moment.
After `B` and after `A` that is not what comes next, and the scanner starts again one character further on.
The `OO` is never looked at, because the `LL` comes first.

The same can be done with whole words.
This pattern finds a word that was written twice by mistake.

```snobol4
  &FULLSCAN = 1
  twice = ' ' SPAN(&UCASE) $ first ' ' *first ' '
  ' SAT ON ON THE MAT ' ? twice  :F(skip)
  OUTPUT = 'Written twice: ' first
skip
```

```text
Written twice: ON
```

[![SPAN takes a word and first is assigned at once; behind the blank, the bead *first looks at first and asks for the same word again. It fails after SAT, and matches after the first ON.][twice]][twice-steps]

The blanks in the pattern make sure that whole words are compared: without them, `THE THEATER` would count as `THE` written twice.

With `.` in place of `$` this pattern does not work.
`first` would not be assigned until the whole match had succeeded, so `*first` finds what the variable held before the match began.

## Quick scan mode and the star

The first line of the program with the word that was written twice matters.

To save work, the scanner is in quick scan mode unless you say otherwise.
It then reckons how many characters the rest of a pattern needs at the least, and does not try where fewer are left.
It cannot know what a part with a star will need, and so it guesses, in two ways.

- It guesses that every part with a `*` in front takes at least one character.
  But such a part may take none: a variable that holds the null string, or a pattern in which one alternative is the null string.
- It guesses that a subject which is too short at one start is too short at every later start.
  But a value that the match has just assigned changes from start to start.

Here the second guess goes wrong.

```snobol4
  twice = ' ' SPAN(&UCASE) $ first ' ' *first ' '
  ' A WONDERFUL HOP HOP ' ? twice  :S(found)
  OUTPUT = 'Quick scan mode misses it.'
found  &FULLSCAN = 1
  ' A WONDERFUL HOP HOP ' ? twice  :F(skip)
  OUTPUT = 'Written twice: ' first
skip
```

```text
Quick scan mode misses it.
Written twice: HOP
```

At the start where `first` becomes `WONDERFUL`, nine letters, only eight characters are left for `*first`.
Quick scan mode concludes that the subject is too short, and gives up, though at a later start `first` is `HOP`.

Setting the keyword `&FULLSCAN` to 1 makes the scanner try everything.
Do that before a match whose pattern has a part with a star that can match without taking a character, or that uses a value which the same match assigns.

It has a price.
With `&FULLSCAN = 1` the scanner no longer protects a pattern from going round in a circle, so two things must be right, and it is as well to get them right always.

- The pattern inside an `ARBNO` must take at least one character.
- A pattern that contains itself, which a later section shows, must take a character before it comes round to itself.

A pattern that breaks one of these rules ends the program at once: with the error `Overflow during pattern matching` or `Stack overflow`, or with no message at all.

A star inside the parentheses of `LEN`, `TAB`, and their kin is not guessed at: `LEN(*count)` may take no character, in either mode.

`&FULLSCAN` is a keyword, and like a variable it keeps its value from one test to the next.
Set it in each section of a solution that needs it, or once in front of `:($property)`, where every test comes by.

## A test inside a pattern

A deferred call of a predicate is a test that the scanner makes when it gets there.
When the predicate succeeds, it gives the null string, which matches without taking a character and lets the scanner go on.
When it fails, that part of the pattern fails, and the scanner goes back to find another way.

The word pattern is content with `HOOP` when it meets `HOOPS`.
With a test behind it, it can be made to want five letters.

```snobol4
  &FULLSCAN = 1
  word = ('H' | 'L') ('O' | 'OO') ('P' | 'PS')
  five = word $ try *EQ(SIZE(try), 5)
  'HOOPS' ? word . found
  OUTPUT = found
  'HOOPS' ? five . found
  OUTPUT = found
```

```text
HOOP
HOOPS
```

[![The beads find HOOP, and try is assigned at once; the test fails, because HOOP has four letters. The scanner backs up, takes 'PS' in place of 'P', and the test succeeds for HOOPS.][test]][test-steps]

The test turned `HOOP` down, and the scanner went back and took `'PS'` in place of `'P'`.
That is the point of a test inside a pattern: a test after the match could only say no, and this one sends the scanner on.

A test takes no character, and here it stands where the subject ends.
Without `&FULLSCAN = 1` the scanner would not even make it, and the second match would fail.

## Functions in patterns

Any function can be called from inside a pattern in this way, your own functions included.
A function that gives a pattern puts that pattern in its place, and a function that gives the null string is there for what it does on the way.

This function counts; `DEFINE`, which makes it, is the subject of the [Functions][concept-functions] concept.
With `FAIL` at the end, the scanner goes through every way of finding one of the eight words, and `tally` is called for each.

```snobol4
  DEFINE('tally()')  :(tally_end)
tally  count = count + 1  :(RETURN)
tally_end
  &FULLSCAN = 1
  word = ('H' | 'L') ('O' | 'OO') ('P' | 'PS')
  count = 0
  'HOP ON THE HOOPS' ? word *tally() FAIL
  OUTPUT = count ' ways to find one of the eight words'
```

```text
3 ways to find one of the eight words
```

The three are `HOP`, `HOOP`, and `HOOPS`.
In quick scan mode the answer would be 2: `HOOPS` ends the subject, and `tally` would not be called for it.

## A pattern that contains itself

A deferred variable may be the very variable that the pattern is being assigned to.
That makes a pattern that contains itself, which is how SNOBOL4 matches things that are nested to any depth.

A present is wrapped in boxes, one inside the other.
Write `[` where a box opens and `]` where it is shut.

```snobol4
  box = '[' (*box | 'RING') ']'
  '[[[RING]]]' ? POS(0) box RPOS(0)  :F(next)
  OUTPUT = 'A ring in three boxes.'
next  '[[RING]' ? POS(0) box RPOS(0)  :S(skip)
  OUTPUT = 'One box is not shut.'
skip
```

```text
A ring in three boxes.
One box is not shut.
```

[![Each time the scanner comes to *box, the pattern box is tried again at that place, and the picture opens a new box inside the last one. The innermost box takes the ring, and then the boxes are shut one after the other, from the inside out.][deferred-evaluation-boxes]][deferred-evaluation-boxes-steps]

The picture opens a box each time the scanner comes to `*box`, so it ends up with the pattern drawn three times over, one inside the other, as the boxes are.

A box holds another box, or the ring.
Without the `*`, the assignment would look up `box` while the pattern is being built, find the null string in it, and build a pattern for one box and no more.

Each time round, the pattern takes a `[` before it comes to `*box`, so it gets further into the subject every time.

A capture with `.` inside such a pattern is made once for each time round, from the outside in, so its variable ends with the innermost piece.

## ARB, written out

`ARB` of the [Backtracking][concept-backtracking] concept is a pattern of this kind, and it can be written with what this concept has brought: nothing, or any one character and then the same again.
`LEN(1)` is the pattern that takes any one character; the [Cursor Positions][concept-cursor-positions] concept has it.

```snobol4
  &FULLSCAN = 1
  anything = '' | LEN(1) *anything
  '123' ? POS(0) anything RPOS(0)  :F(next)
  OUTPUT = 'anything has taken all of 123.'
next  'HIP HOP' ? 'H' anything . between 'P' RPOS(0)  :F(skip)
  OUTPUT = '[' between ']'
skip
```

```text
anything has taken all of 123.
[IP HO]
```

[![The pattern anything is the null string, or one character and then anything again. It matches the null string first, and RPOS(0) fails. Each time, the scanner goes back, LEN(1) takes one character, and the pattern is tried again one box further in, until the null string in the fourth box leaves the cursor at the end of 123.][slides-arb]][slides-arb-steps]

The null string is the first alternative, so `anything` starts by taking nothing, and takes one character more each time the scanner comes back to it, exactly as `ARB` does.
It needs full scan mode, because its starred part can match without taking a character; in quick scan mode the first match of the program fails.

## Side by side

Inside `ARBNO`, a deferred pattern matches any number of things side by side, each of which may again hold more.

In this family tree a person is a name, and the children of a person stand in parentheses behind the name, with commas between them.
Ada's children are Ben and Eve, and Ben's are Cleo and Dan.
The `| ''` at the end makes the children a part that may be missing: a person without children is a name and no more.

```snobol4
  name = SPAN(&UCASE)
  person = name ('(' *person ARBNO(',' *person) ')' | '')
  'ADA(BEN(CLEO,DAN),EVE)' ? POS(0) person RPOS(0)  :F(skip)
  OUTPUT = 'A family tree.'
skip
```

```text
A family tree.
```

Both starred parts take a name before anything else, so this pattern is safe in either mode.

## A pattern that starts with itself

A pattern must take something from the subject before it comes round to itself.
One that starts with itself, such as `row = *row ' HOP' | 'HOP'`, asks the scanner to match `row` in order to match `row`.

What CSNOBOL4 does with it depends on the mode.
In quick scan mode the guess that a starred part takes a character happens to break the circle, and the pattern works.
With `&FULLSCAN = 1` the circle is not broken: the pattern calls itself until the interpreter has no room left, and the program stops, with the message `Stack overflow` or with none.

Do not lean on the mode.
Turn such a pattern round, so that it starts with something else, and it works in both: `row = 'HOP' (' ' *row | '')`.

Even a pattern that is written well cannot go down without end.
`box` matches a ring in 500 boxes; some dozens more, and the program stops with `Overflow during pattern matching`.

## Unevaluated expressions

What the star makes is a value like any other, with a data type of its own, `EXPRESSION`.
It can be kept in a variable, and the function `EVAL`, which the [Run-Time Compilation][concept-run-time-compilation] concept describes, works it out on demand.
In `area = *(width * width)` the first star defers, and the second, with a blank on each side, multiplies: `EVAL(area)` gives the square of whatever `width` holds at that moment.

## The cost

A deferred part is worked out every time the scanner reaches it, also in attempts that fail.
Inside a pattern that the scanner tries at every start of a long subject, a slow function is called many times.

When a value never changes after the pattern is built, leave the star off.
When it changes from one match to the next, the star is what lets you build the pattern once.

[concept-replacement]: /tracks/snobol4/concepts/replacement
[concept-cursor-positions]: /tracks/snobol4/concepts/cursor-positions
[concept-functions]: /tracks/snobol4/concepts/functions
[concept-run-time-compilation]: /tracks/snobol4/concepts/run-time-compilation
[twice]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/deferred-evaluation-twice-light.svg
[twice-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/deferred-evaluation-twice-light.svg#f0
[deferred-evaluation-double]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/deferred-evaluation-double-light.svg
[deferred-evaluation-double-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/deferred-evaluation-double-light.svg#f0
[deferred-evaluation-boxes]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/deferred-evaluation-boxes-light.svg
[deferred-evaluation-boxes-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/deferred-evaluation-boxes-light.svg#f0
[test]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/deferred-evaluation-test-light.svg
[test-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/deferred-evaluation-test-light.svg#f0
[slides-arb]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/slides-arb-light.svg
[slides-arb-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/slides-arb-light.svg#f0
[concept-backtracking]: /tracks/snobol4/concepts/backtracking
