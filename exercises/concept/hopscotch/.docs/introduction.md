# Introduction

## Backtracking

The scanner does not match a pattern in one sweep.
It takes the first way it can go, and when it gets stuck it goes back to the last place where it had a choice, and takes the next way.
This going back is called backtracking.

You have watched it happen.
In the subject `'LOOPS'`, the word pattern `('H' | 'L') ('O' | 'OO') ('P' | 'PS')` takes `'O'`, finds no `P` behind it, goes back, and takes `'OO'`.

### Going back

```snobol4
  'SUNDAYS' ? ('SUN' | 'SUNDAY') . found 'S'  :F(skip)
  OUTPUT = found
skip
```

```text
SUNDAY
```

`'SUN'` matched, no `S` came after it, and the scanner went back and took `'SUNDAY'`.

[![The bead 'SUN' matches but 'S' does not follow it, so the scanner backs up, takes 'SUNDAY' instead, and then 'S' matches.][alternative]][alternative-steps]

Without the `'S'` behind it, the pattern would have found `SUN`: as the Capturing concept showed, the scanner is content with the first way that works, and does not look for the longest.
The patterns of this concept all live by that rule.

### ARB

`ARB` matches anything at all.
It behaves like a row of alternatives that nobody had to write: no character, or one, or two, and so on.
As with all alternatives, the first that lets the rest of the pattern match is taken, so `ARB` takes as little as it can.

```snobol4
  'HIP HOP' ? 'H' ARB . between 'P'  :F(next)
  OUTPUT = '[' between ']'
next  'HIP HOP' ? 'H' ARB . between 'P' RPOS(0)  :F(skip)
  OUTPUT = '[' between ']'
skip
```

```text
[I]
[IP HO]
```

The first statement stopped at the first `P` it could reach.
In the second, `RPOS(0)` turned that `P` down, and the scanner went back into `ARB` until the `P` was the last one.

[![ARB takes no character at first, then I, and 'P' matches; but RPOS(0) fails there, and the scanner backs into ARB for one character more, again and again, until 'P' is the end of the subject.][arb]][arb-steps]

### ARBNO

`ARBNO(pattern)` matches the pattern any number of times in a row: no times, once, twice, and so on.
Like `ARB`, it starts with the least, and adds one repetition each time the scanner comes back to it.

```snobol4
  'HAHAHA!' ? POS(0) ARBNO('HA') '!' RPOS(0)  :F(skip)
  OUTPUT = 'That is a laugh.'
skip
```

```text
That is a laugh.
```

[![ARBNO starts with no repetition; each time the exclamation mark fails, the scanner backs into ARBNO and it matches one more HA.][arbno]][arbno-steps]

The pattern inside `ARBNO` can be any pattern.
This statement tests that a line is made of the eight words and nothing else: one word, and then any number of times a blank and a word.

```snobol4
  word = ('H' | 'L') ('O' | 'OO') ('P' | 'PS')
  'HOP LOOPS HOOP' ? POS(0) word ARBNO(' ' word) RPOS(0)  :F(skip)
  OUTPUT = 'Every word is one of the eight.'
skip
```

```text
Every word is one of the eight.
```

In the middle of the line the scanner first finds `LOOP`, and only when no blank follows does it go back for `LOOPS`.

[![ARBNO starts with no repetition, and adds a blank and a word each time the scanner comes back to it. In the middle of the line the word pattern first finds LOOP; no blank follows, so the scanner goes back into it for LOOPS.][backtracking-words]][backtracking-words-steps]

### A list in a sentence

"One thing, and then any number of times a separator and another thing" is how a list is written, and people write lists in more than one way.
In these sentences the things of a list are parted by a comma, by `AND`, or by both.

```snobol4
  item = SPAN(&UCASE)
  comma = ', AND ' | ' AND ' | ', '
  list = item ARBNO(comma item)
  trip = POS(0) item . who ' WENT TO ' list . where ' LOOKING FOR ' list . what '.' RPOS(0)
  'YOU WENT TO SCHOOL AND WORK LOOKING FOR FUN, FROLIC AND FANTASY.' ? trip  :F(skip)
  OUTPUT = who ' | ' where ' | ' what
  'HE WENT TO ALBERTSONS, ALDI, AND KROGER LOOKING FOR PINEAPPLES, AND BANANAS.' ? trip  :F(skip)
  OUTPUT = who ' | ' where ' | ' what
skip
```

```text
YOU | SCHOOL AND WORK | FUN, FROLIC AND FANTASY
HE | ALBERTSONS, ALDI, AND KROGER | PINEAPPLES, AND BANANAS
```

One pattern answers three questions about a sentence: who went, where to, and looking for what.
Each list is as long as it has to be: `ARBNO` adds a separator and an item until the words that must come next, ` LOOKING FOR ` or the period, are there.
The longest separator is written first in `comma`, so that `, AND ` is taken whole where it stands.

[![A list is an item, and then any number of times a comma or an AND and another item. Each time round, ARBNO tries the three ways of writing what stands between two items, in the order in which they are written.][backtracking-list]][backtracking-list-steps]

The pattern inside `ARBNO` must take at least one character each time.
As the scanner is set by default, a pattern there that can match without taking a character does no harm; in full scan mode, which the next concept brings, a match that fails then ends the program with an error.

### BAL

`BAL` matches a piece of text in which the parentheses are balanced: every `(` has its `)`, properly nested.
It takes the shortest such piece first, and a longer one each time the scanner comes back to it.
It always takes at least one character.

`BREAK(')')` cannot do this work, because it stops at the first `)` it meets.

```snobol4
  sum = '6 * (2 + (9 - 4))'
  sum ? '(' BREAK(')') . inside ')'  :F(next)
  OUTPUT = 'BREAK: ' inside
next  sum ? '(' BAL . inside ')'  :F(skip)
  OUTPUT = 'BAL: ' inside
skip
```

```text
BREAK: 2 + (9 - 4
BAL: 2 + (9 - 4)
```

[![BAL takes the shortest balanced piece first, the 2, and a longer one each time the scanner backs into it. It cannot stop inside the inner parentheses.][bal]][bal-steps]

A character other than a parenthesis is balanced by itself, so `BAL` first takes the `2`.
Once it has taken the inner `(`, it cannot stop until it has taken the `)` that belongs to it.

[alternative]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-alternative-light.svg
[alternative-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-alternative-light.svg#f0
[arb]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-arb-light.svg
[arb-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-arb-light.svg#f0
[arbno]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-arbno-light.svg
[arbno-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-arbno-light.svg#f0
[bal]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-bal-light.svg
[bal-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-bal-light.svg#f0
[backtracking-words]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-words-light.svg
[backtracking-words-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-words-light.svg#f0
[backtracking-list]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-list-light.svg
[backtracking-list-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-list-light.svg#f0
