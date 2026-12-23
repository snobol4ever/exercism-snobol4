# About

A match that succeeds says that the pattern is somewhere in the subject, and no more.
With the word pattern of the last concept, `('H' | 'L') ('O' | 'OO') ('P' | 'PS')`, it does not say which of the eight words was found.
But a pattern match can do more than succeed or fail: it can hand you the pieces of the subject that it matched.
A match leaves three questions open, and there is an operator for each: which piece was matched (`.`), how far the scanner got (`$`), and where in the subject it was (`@`).

## Conditional assignment

A `.` after a pattern, with a blank on each side and a variable after it, captures what that pattern matched.
When the whole match has succeeded, the variable is given the piece of the subject that the pattern took.
The pattern is on the left and the variable on the right, the other way round from `=`.

```snobol4
  word = ('H' | 'L') ('O' | 'OO') ('P' | 'PS')
  'WHOOPS' ? word . found  :F(skip)
  OUTPUT = found
skip
```

```text
HOOP
```

[![Nothing fits at W. At cursor 1 the beads 'H' and 'O' match, 'P' and 'PS' fail, the scanner goes back for 'OO', and 'P' matches. When the match has succeeded, found gets HOOP.][found]][found-steps]

The capture is the piece that the pattern matched, not the whole subject: in `GALLOPS` the same statement finds `LOP`, and in `GRASSHOPPER` it finds `HOP`.

This is called conditional assignment, because it happens only on the condition that the whole match succeeds.

## Which alternative was found

A capture behind alternatives in parentheses tells which of them matched.
Where a match starts counts for more than the order of the alternatives, and now that can be seen.

```snobol4
  'LOOP THE HOOP' ? ('HOOP' | 'LOOP') . found  :F(skip)
  OUTPUT = found
skip
```

```text
LOOP
```

When two alternatives match at the same start, the one that is written first is found.
The word pattern has its shorter alternatives first, and the pattern `longest` below has the longer ones first.

```snobol4
  word = ('H' | 'L') ('O' | 'OO') ('P' | 'PS')
  longest = ('H' | 'L') ('OO' | 'O') ('PS' | 'P')
  'HULA HOOPS' ? word . found
  OUTPUT = found
  'HULA HOOPS' ? longest . found
  OUTPUT = found
```

```text
HOOP
HOOPS
```

When one alternative is the beginning of another and the longer one is wanted, write the longer one first.

## A capture for each part

The `.` belongs to the one pattern in front of it: it is done before concatenation and before `|`.
So each part of a pattern can have a capture of its own, and parentheses give one capture to several parts together.

```snobol4
  'WHOOPS' ? (('H' | 'L') . first ('O' | 'OO') . middle ('P' | 'PS') . last) . whole  :F(skip)
  OUTPUT = whole ' = ' first ' + ' middle ' + ' last
skip
```

```text
HOOP = H + OO + P
```

[![Each part of the pattern has a capture of its own, and one more capture goes around all three: first gets H, middle gets OO, last gets P, and whole gets HOOP.][parts]][parts-steps]

The parentheses matter.
Without them, in `'H' | 'L' . first`, the capture would belong to the `'L'` alone.

## The rest of the subject

`REM` is a pattern that matches the rest of the subject, from the cursor to the end, whatever it is.
With a capture, it takes what comes behind the part of a line that is known.

```snobol4
  sign = 'CLOSED UNTIL MONDAY'
  sign ? ('OPEN' | 'CLOSED') . state ' UNTIL ' REM . day  :F(skip)
  OUTPUT = 'The shop is ' state '.'
  OUTPUT = 'That will change on ' day '.'
skip
```

```text
The shop is CLOSED.
That will change on MONDAY.
```

[![The bead 'OPEN' fails and 'CLOSED' matches, ' UNTIL ' matches, and REM takes all that is left. When the match has succeeded, state gets CLOSED and day gets MONDAY.][rest]][rest-steps]

When nothing is left, `REM` matches without taking a character, and its capture assigns the null string: for the sign `'CLOSED UNTIL '`, the match succeeds and `day` is the null string.

## What a capture leaves alone

When the match fails, nothing is assigned, and the variable keeps whatever it held before.
So a value for "not found" can be assigned first.

```snobol4
  word = ('H' | 'L') ('O' | 'OO') ('P' | 'PS')
  found = 'none of the eight'
  'HIP' ? word . found
  OUTPUT = found
```

```text
none of the eight
```

[![The bead 'H' matches, but no O follows it, and no other start fits either. The match fails, and found is not assigned.][failure]][failure-steps]

A variable can keep an old value after a match that succeeded, too, when its capture stands in an alternative that the match did not go through.
A capture never clears its variable.
When a variable should not keep what an earlier statement left in it, give it a value before the match.

```snobol4
  day = 'FRIDAY'
  'SEE YOU ON SUNDAY' ? 'SATURDAY' . day | 'SUNDAY'  :F(skip)
  OUTPUT = 'The match succeeded, and day is still ' day
skip
```

```text
The match succeeded, and day is still FRIDAY
```

## Watching a match

`OUTPUT` is a variable, so a capture can go straight to it.
`. OUTPUT` prints the piece when the match has succeeded, which is the quickest way to see what a pattern took.
This statement looks for one of the eight words with an `S` behind it.

```snobol4
  word = ('H' | 'L') ('O' | 'OO') ('P' | 'PS')
  'HOP IN LOOPS' ? word . OUTPUT 'S'
```

```text
LOOP
```

[![The scanner finds HOP at the front, but no S follows it, and that attempt is given up. At cursor 7 it finds LOOP with an S behind it. Only then, when the match has succeeded, is LOOP printed.][capturing-watch]][capturing-watch-steps]

## Immediate assignment

A `$` in place of the `.` assigns at once, each time its pattern matches, also in an attempt that the scanner gives up afterwards.
It belongs to the one pattern in front of it, as the `.` does.

```snobol4
  word = ('H' | 'L') ('O' | 'OO') ('P' | 'PS')
  'HOP IN LOOPS' ? word $ OUTPUT 'S'
```

```text
HOP
LOOP
```

[![With $ the piece is printed at the moment the word pattern matches: HOP at the front, in an attempt that the scanner gives up because no S follows, and LOOP at cursor 7.][capturing-immediate]][capturing-immediate-steps]

The scanner matched `HOP` at the front, found no `S` behind it, gave it up, and went on.
With `$`, the `HOP` was printed at the moment it matched.
So `$ OUTPUT` shows what the scanner tries, which is a great help with a pattern that does not do what you expect.

One thing has to be known about the scanner here.
It does not try a part of a pattern when too little of the subject is left for that part and for everything behind it.
The statement `'HOP' ? 'HOP' $ OUTPUT 'S'` prints nothing: three characters cannot hold a `HOP` and an `S`, so the `'HOP'` is not even tried.
A pattern that takes no characters, such as `RPOS(0)`, asks for nothing, so what stands in front of it is always tried.

A value that was assigned at once stays, also when the match fails in the end, and each new match of the pattern assigns again.
That tells how far a match got.
A round of hopscotch is a hop, a skip, and a jump.

```snobol4
  last = 'the start'
  'HOP SKIP HOP JUMP' ? POS(0) 'HOP' $ last ' ' 'SKIP' $ last ' ' 'JUMP' $ last RPOS(0)  :S(skip)
  OUTPUT = 'The round went wrong after ' last '.'
skip
```

```text
The round went wrong after SKIP.
```

`last` was assigned twice, first `HOP` and then `SKIP`, and it keeps the value that it was given last.

Use the `.` for the pieces of a match that succeeded, and the `$` for what happened on the way.

A value that was assigned at once can also be used further on in the same match, as the [Deferred Evaluation][concept-deferred-evaluation] concept shows.

With the round `'HOP SKIP HOP'`, which is a letter too short for the whole pattern, nothing would be tried, and `last` would still be `the start`.
This looking ahead of the scanner is called quick scan mode, and the [Backtracking][concept-backtracking] concept says more about it.

## What is captured

A captured piece is a string, also when it is made of digits.
It works as a number in arithmetic, but it is not identical to the number.

```snobol4
  'ROUTE 66' ? 'ROUTE ' REM . road  :F(skip)
  OUTPUT = road + 1
  OUTPUT = DATATYPE(road)
  IDENT(road, 66)  :S(skip)
  OUTPUT = 'The string 66 is not identical to the number 66.'
skip
```

```text
67
STRING
The string 66 is not identical to the number 66.
```

Compare a captured number with `EQ`, or add 0 to it first: `road + 0` is an integer.

The blank after the `.` is not a matter of style.
Without it, `.found` means something else, the name of the variable, and the statement goes wrong without a message.

```snobol4
  'WHOOPS' ? 'HOOP' .found  :S(skip)
  OUTPUT = 'No match, and no error message.'
skip
```

```text
No match, and no error message.
```

All the operators of a pattern have their order: `.` and `$` are done first, then the blank of concatenation, then `|`.

## The cursor

`@` in front of a variable is a pattern that takes no characters and assigns the cursor to the variable, at once.
It tells where in the subject something was found, and the [Cursor Positions][concept-cursor-positions] concept has more about it.

```snobol4
  word = ('H' | 'L') ('O' | 'OO') ('P' | 'PS')
  'GRASSHOPPER' ? @place word . found  :F(skip)
  OUTPUT = found ' starts at cursor ' place
skip
```

```text
HOP starts at cursor 5
```

[concept-deferred-evaluation]: /tracks/snobol4/concepts/deferred-evaluation
[concept-backtracking]: /tracks/snobol4/concepts/backtracking
[concept-cursor-positions]: /tracks/snobol4/concepts/cursor-positions
[found]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/capturing-found-light.svg
[found-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/capturing-found-light.svg#f0
[parts]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/capturing-parts-light.svg
[parts-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/capturing-parts-light.svg#f0
[rest]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/capturing-rest-light.svg
[rest-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/capturing-rest-light.svg#f0
[failure]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/capturing-failure-light.svg
[failure-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/capturing-failure-light.svg#f0
[capturing-watch]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/capturing-watch-light.svg
[capturing-watch-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/capturing-watch-light.svg#f0
[capturing-immediate]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/capturing-immediate-light.svg
[capturing-immediate-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/capturing-immediate-light.svg#f0
