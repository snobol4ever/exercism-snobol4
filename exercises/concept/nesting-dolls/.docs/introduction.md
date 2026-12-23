# Introduction

## Deferred Evaluation

A pattern is a value, and it is built before it is used.
When a statement builds a pattern, every variable in it is looked up there and then, and the pattern is made from what the variables hold.

A `*` in front of a variable puts that off.
The variable is looked up later, at the moment the scanner reaches that part of the pattern, and again each time it reaches it.
This is called deferred evaluation.

### Later, not now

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

### Using what the match has just found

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

### Quick scan mode and the star

The first line of the program with the word that was written twice matters.

To save work, the scanner is in quick scan mode unless you say otherwise.
It then reckons how many characters the rest of a pattern needs at the least, and does not try where fewer are left.
It cannot know what a part with a star will need, and so it guesses, in two ways.

- It guesses that every part with a `*` in front takes at least one character.
  But such a part may take none: a variable that holds the null string, or a pattern in which one alternative is the null string.
- It guesses that a subject which is too short at one start is too short at every later start.
  But a value that the match has just assigned changes from start to start.
  In `' A WONDERFUL HOP HOP '` the pattern above finds no word written twice: `WONDERFUL` is too long for what is left behind it, and the scanner gives up before it comes to `HOP`.

Setting the keyword `&FULLSCAN` to 1 makes the scanner try everything.
Do that before a match whose pattern has a part with a star that can match without taking a character, or that uses a value which the same match assigns.

It has a price.
With `&FULLSCAN = 1` the scanner no longer protects a pattern from going round in a circle, so two things must be right, and it is as well to get them right always.

- The pattern inside an `ARBNO` must take at least one character.
- A pattern that contains itself, which the next section shows, must take a character before it comes round to itself.

A pattern that breaks one of these rules ends the program at once: with the error `Overflow during pattern matching` or `Stack overflow`, or with no message at all.

`&FULLSCAN` is a keyword, and like a variable it keeps its value from one test to the next.
Set it in each section of a solution that needs it, or once in front of `:($property)`, where every test comes by.

### A pattern that contains itself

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

### Side by side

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

[twice]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/deferred-evaluation-twice-light.svg
[twice-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/deferred-evaluation-twice-light.svg#f0
[deferred-evaluation-double]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/deferred-evaluation-double-light.svg
[deferred-evaluation-double-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/deferred-evaluation-double-light.svg#f0
[deferred-evaluation-boxes]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/deferred-evaluation-boxes-light.svg
[deferred-evaluation-boxes-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/deferred-evaluation-boxes-light.svg#f0
