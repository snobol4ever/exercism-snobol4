# About

The scanner does not match a pattern in one sweep.
It takes the first way it can go, and when it gets stuck it goes back to the last place where it had a choice, and takes the next way.
This going back is called backtracking.

You have watched it happen.
In the subject `'LOOPS'`, the word pattern `('H' | 'L') ('O' | 'OO') ('P' | 'PS')` takes `'O'`, finds no `P` behind it, goes back, and takes `'OO'`.

## Going back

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

## Watching every way

`FAIL` is a pattern that never matches.
At the end of a pattern it sends the scanner back, again and again, until no way is left.
With `$ OUTPUT` in front of it, every way through the pattern is printed.

```snobol4
  word = ('H' | 'L') ('O' | 'OO') ('P' | 'PS')
  'LOOPS' ? word $ OUTPUT FAIL
```

```text
LOOP
LOOPS
```

There are two ways through this subject, and the scanner by itself takes the first.
A statement that ends in `FAIL` always fails, so a capture with `.` in it is never made: `$` is the one to use.

## ARB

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

## BREAK and BREAKX in place of ARB

`ARB` creeps up on what follows it, one character at a time.
Where a piece ends at a known character, `BREAK` goes straight there: `'H' BREAK('P') . between 'P'` finds the `I` of `HIP HOP` in one step.

`BREAK` stops at the first character of its set and stays there.
`BREAKX(set)` is a `BREAK` that tries again: each time the scanner comes back to it, it goes on to the next character of its set.
That is the tool when what follows is longer than one character.

```snobol4
  line = 'HOP ON THE HOOPS'
  line ? POS(0) BREAK('O') . front 'OO'  :S(next)
  OUTPUT = 'BREAK stops at the first O and stays there.'
next  line ? POS(0) BREAKX('O') . front 'OO'  :F(skip)
  OUTPUT = 'BREAKX goes on to the next O: [' front ']'
skip
```

```text
BREAK stops at the first O and stays there.
BREAKX goes on to the next O: [HOP ON THE H]
```

[![BREAKX('O') stops before the first O, where 'OO' does not match. The scanner backs into it twice, and each time it goes on to the next O, until 'OO' matches.][breakx]][breakx-steps]

`BREAKX` tried three places, one in front of each `O` that it came to, where `ARB` would have tried thirteen.

Mind the `POS(0)`.
Without it the first statement succeeds, with the wrong piece: the scanner starts again behind the first `O`, and `front` is `N THE H`.

`ARB` as the first part of a pattern that is not pinned does no work: the scanner tries every start by itself.

## ARBNO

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

## A list in a sentence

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
As the scanner is set by default, a pattern there that can match without taking a character does no harm: the scanner notices a repetition that took no character, and stops repeating.
With `&FULLSCAN = 1`, which a later section describes, it goes round and round until its stack is full, and a match that fails ends the program with the message `Overflow during pattern matching`.

Where the thing to repeat is one character out of a set, `SPAN` does the work faster.
`ARBNO` is for the case where the characters must be given back: `SPAN(&UCASE) 'S'` cannot match `LOOPS`, because `SPAN` takes the `S` as well and keeps it, and `ARBNO(ANY(&UCASE)) 'S'` can.

## BAL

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

Because one character is enough for it, `BAL` has to be pinned at both ends to test a whole string.

```snobol4
  'TEA (WITH MILK (AND SUGAR)) AT FOUR' ? POS(0) BAL RPOS(0)  :F(next)
  OUTPUT = 'Every parenthesis has its partner.'
next  'TEA (WITH MILK (AND SUGAR) AT FOUR' ? POS(0) BAL RPOS(0)  :S(skip)
  OUTPUT = 'One is left open.'
skip
```

```text
Every parenthesis has its partner.
One is left open.
```

When a `(` is never closed, a pattern that is not pinned does not fail for that: the scanner goes on to the next `(`.
In the second of the two subjects above, `'(' BAL . inside ')'` finds the pair that is complete, and `inside` is `AND SUGAR`.

`BAL` knows `(` and `)` only.
And because it always takes a character, `'(' BAL ')'` does not find a pair with no character in it, `()`: write `'(' (BAL | '') ')'` for that.

## Patterns that try again, and patterns that do not

Only some patterns have another way to match when the scanner comes back to them.

| Pattern | When the scanner comes back to it |
| --- | --- |
| a string, `ANY`, `NOTANY`, `SPAN`, `BREAK`, `REM`, `POS`, `RPOS` | it has no other way, and the scanner goes back further |
| alternatives, `a \| b` | the next alternative is tried |
| `ARB` | it takes one character more |
| `BREAKX(set)` | it goes on to the next character of its set |
| `ARBNO(pattern)` | it tries one repetition more |
| `BAL` | it takes the next longer balanced piece |

The patterns of the [Cursor Positions][concept-cursor-positions] concept, `LEN`, `TAB`, `RTAB` and `@`, belong in the first row.

## FENCE

`FENCE` matches without taking a character, and lets the scanner through once.
If the scanner comes back to it, the whole match fails on the spot: no part in front of the fence is tried again, and no later start is tried either.
What was matched in front of the fence is final.

That answers a question that the scanner alone gets wrong: does the first `H` or `L` of a line start one of the eight words?

```snobol4
  starts_word = ANY('HL') FENCE ('O' | 'OO') ('P' | 'PS')
  'A HOOP' ? starts_word  :F(next)
  OUTPUT = 'A HOOP: yes'
next  'HULA HOOP' ? starts_word  :S(skip)
  OUTPUT = 'HULA HOOP: no'
skip
```

```text
A HOOP: yes
HULA HOOP: no
```

[![ANY('HL') takes the H of HULA and the scanner passes FENCE. No O follows, and FENCE lets no bead be tried again, so the HOOP further on is never found.][fence]][fence-steps]

Without the fence the second answer would be yes: the scanner would leave `HULA` behind, start again further on, and find `HOOP`.

A fence in the wrong place spoils a pattern.
`('H' | 'L') ('O' | 'OO') FENCE ('P' | 'PS')` no longer finds `LOOP` in `LOOPS`: `'O'` matches, the scanner passes the fence, no `P` follows, and the way back to `'OO'` is shut.

## ABORT

`ABORT` is blunter: the moment the scanner reaches it, the whole match fails.
It stands behind something that must not be found, in a pattern that says "this, unless that comes first".

```snobol4
  allowed = 'NO' ABORT | 'HOP'
  'HOP, BUT NO JUMPING' ? allowed  :F(next)
  OUTPUT = 'You may hop.'
next  'DO NOT HOP' ? allowed  :S(skip)
  OUTPUT = 'You may not.'
skip
```

```text
You may hop.
You may not.
```

[![No bead matches at the first three starts. At cursor 3 the bead 'NO' matches, the scanner reaches ABORT, and the match is over, though HOP lies ahead.][abort]][abort-steps]

At each start both alternatives are tried, so whichever of the two words comes first in the line decides.

## How much the scanner tries

By default the scanner is in quick scan mode.
It then leaves out attempts that it can tell are hopeless.
It knows the least number of characters that the rest of a pattern needs, and where fewer are left it does not try.

Setting the keyword `&FULLSCAN` to 1 makes the scanner try everything.
The `@OUTPUT` in the pattern below prints the cursor at each start; the [Cursor Positions][concept-cursor-positions] concept describes it.

```snobol4
  'HOOP' ? @OUTPUT 'HIP'
  OUTPUT = 'and with every start tried:'
  &FULLSCAN = 1
  'HOOP' ? @OUTPUT 'HIP'
```

```text
0
1
and with every start tried:
0
1
2
3
4
```

At cursor 2 only two characters are left, and `'HIP'` needs three, so quick scan mode stops there.

For the patterns of this concept the answer is the same in both modes, and quick scan mode is faster.
The [Deferred Evaluation][concept-deferred-evaluation] concept has patterns for which the scanner cannot know what they need, and there the mode changes the answer.

The bead diagrams of these lessons are recorded with `&FULLSCAN` at 1, so they show every step.

## The price

Backtracking is what makes a pattern so much more than a search for a fixed text, and it has a price.
A pattern with several `ARB`s can make the scanner try a great many combinations before it gives up.
When a match is slow, look for an `ARB` that a `BREAK` or a `BREAKX` could replace, an `ARBNO` that a `SPAN` could replace, or a place where a `FENCE` belongs.

[concept-cursor-positions]: /tracks/snobol4/concepts/cursor-positions
[concept-deferred-evaluation]: /tracks/snobol4/concepts/deferred-evaluation
[alternative]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-alternative-light.svg
[alternative-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-alternative-light.svg#f0
[arb]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-arb-light.svg
[arb-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-arb-light.svg#f0
[arbno]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-arbno-light.svg
[arbno-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-arbno-light.svg#f0
[bal]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-bal-light.svg
[bal-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-bal-light.svg#f0
[breakx]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-breakx-light.svg
[breakx-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-breakx-light.svg#f0
[fence]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-fence-light.svg
[fence-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-fence-light.svg#f0
[abort]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-abort-light.svg
[abort-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-abort-light.svg#f0
[backtracking-words]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-words-light.svg
[backtracking-words-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-words-light.svg#f0
[backtracking-list]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-list-light.svg
[backtracking-list-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/backtracking-list-light.svg#f0
