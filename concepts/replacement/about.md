# About

A pattern match can change its subject.
Put an `=` and a value behind the pattern, and the piece of the subject that the pattern matched is replaced by that value.

## The replacement statement

```snobol4
  word = 'LOOPHOLE'
  word ? 'LOOP' = 'PEEP'
  OUTPUT = word
```

```text
PEEPHOLE
```

Everything between the `?` and the `=` is the pattern, and what stands behind the `=` is the new piece.
The subject has to be a variable, because the statement gives it a new value.
When the pattern is not found, the statement fails and the variable is left as it was.

Only the first match is replaced: the scanner stops at the first place where the pattern matches.

```snobol4
  chant = 'HOP HOP HOP'
  chant ? 'HOP' = 'SKIP'
  OUTPUT = chant
```

```text
SKIP HOP HOP
```

[![The scanner finds the first HOP at cursor 0 and stops there, and the statement replaces that one with SKIP.][first]][first-steps]

A subject that is not a variable stops the program when the statement is reached.

```snobol4
  chant = 'HOP HOP HOP'
  TRIM(chant) ? 'HOP' = 'SKIP'
```

```text
prog.sno:2: Error 8 in statement 2 at level 0
Variable not present where required
```

## Deleting

With nothing behind the `=`, the matched piece is replaced by the null string, which removes it.
Pinned with `POS(0)` or `RPOS(0)`, such a statement trims the front or the back of a string.

```snobol4
  title = '  TEA TIME  '
  title ? POS(0) SPAN(' ') =
  title ? SPAN(' ') RPOS(0) =
  OUTPUT = '[' title ']'
```

```text
[TEA TIME]
```

[![POS(0) and SPAN(' ') match the blanks at the front, and the statement, which has nothing behind its equals sign, removes them.][strip]][strip-steps]

## Inserting

A pattern that takes no characters replaces no characters, so its statement puts something in.
`POS(0)` and `RPOS(0)` take no characters, and here they turn a `HOOP` into `WHOOPS`.

```snobol4
  word = 'HOOP'
  word ? POS(0) = 'W'
  word ? RPOS(0) = 'S'
  OUTPUT = word
```

```text
WHOOPS
```

## Replacing every match

To replace every match, repeat the statement until it fails.
It is a loop of one statement: a goto on success leads back to the statement itself.

```snobol4
  chant = 'HOP HOP HOP'
swap  chant ? 'HOP' = 'SKIP'  :S(swap)
  OUTPUT = chant
```

```text
SKIP SKIP SKIP
```

[![The replacement at swap changes the first HOP it finds and goes back to itself. After three rounds no HOP is left, the match fails, and the loop is over.][replacement-every]][replacement-every-steps]

Two loops of this kind never end.
The first has a new piece that holds the pattern again.
Three rounds by hand show what the loop would do.

```snobol4
  chant = 'HOP'
  chant ? 'HOP' = 'HIP HOP'
  chant ? 'HOP' = 'HIP HOP'
  chant ? 'HOP' = 'HIP HOP'
  OUTPUT = chant
```

```text
HIP HIP HIP HOP
```

Every round brings a new `HOP` with it, so the statement never fails.

The second has a pattern that can match without taking a character, here because its last alternative is the null string.
Such a pattern matches every string, at cursor 0, as often as it is asked.

```snobol4
  name = 'ABC'
  name ? (SPAN(' ') | '') = '_'
  name ? (SPAN(' ') | '') = '_'
  OUTPUT = name
```

```text
__ABC
```

Before you send a replacement back to itself, make sure that the new piece cannot match the pattern, and that the pattern cannot match without taking a character.
When a loop of yours does not stop, `&STLIMIT` finds it, as the [Loops][concept-loops] concept showed.

When the new piece has to hold the pattern, go by way of a character that is not in the text: mark every match first, and then replace the marks.

```snobol4
  chant = 'HOP HOP HOP'
mark  chant ? 'HOP' = '*'  :S(mark)
fill  chant ? '*' = 'HIP HOP'  :S(fill)
  OUTPUT = chant
```

```text
HIP HOP HIP HOP HIP HOP
```

## Using what was matched

The new piece is worked out after the match has succeeded, so it can use what the pattern captured.
The matched piece can be a part of the new piece, which is how something is put around it.

```snobol4
  word = ('H' | 'L') ('O' | 'OO') ('P' | 'PS')
  line = 'JUMP THROUGH THE HOOPS'
  line ? word . found = '[' found ']'
  OUTPUT = line
```

```text
JUMP THROUGH THE [HOOP]S
```

What is replaced is what the scanner found, and the word pattern finds `HOOP` in `HOOPS`, as the [Capturing][concept-capturing] concept showed.

The new piece can also be the captured pieces in another order.
Ada, Ben, and Cleo take turns, and whoever has had a turn goes to the end of the row.

```snobol4
  row = 'ADA BEN CLEO'
  row ? POS(0) BREAK(' ') . player ' ' REM . others = others ' ' player
  OUTPUT = player ' has had a turn. The row is now: ' row
```

```text
ADA has had a turn. The row is now: BEN CLEO ADA
```

The pattern takes the whole row apart, into the first name and all the others, and the new piece puts the two together the other way round.

Everything that the pattern matched is replaced, captured or not.
A pattern often matches a neighbor only to find the right place, and then the new piece has to put the neighbor back.
This loop gives every word behind a blank a capital letter.

```snobol4
  title = 'tea for two'
capital  title ? ' ' ANY(&LCASE) . letter = ' ' REPLACE(letter, &LCASE, &UCASE)  :S(capital)
  OUTPUT = title
```

```text
tea For Two
```

[![The blank matches at cursor 3 and ANY takes the f, which is captured. Both characters are replaced: the blank is put back, and the f comes back as a capital.][capital]][capital-steps]

The blank is matched to find the place, and the new piece starts with a blank to put it back.
The loop ends, because behind every blank there is now a capital, which `ANY(&LCASE)` does not match.

## Taking a string apart

A replacement that removes the piece it has captured takes that piece off the front of a string.
Repeated until it fails, it goes through a string piece by piece.
Most SNOBOL4 programs that work on text have this loop in them.

```snobol4
  line = 'HOP SKIP JUMP'
  line = line ' '
take  line ? POS(0) BREAK(' ') . word ' ' =  :F(shown)
  OUTPUT = word  :(take)
shown
```

```text
HOP
SKIP
JUMP
```

[![BREAK takes the first word, HOP, which is captured, and the blank behind it matches. The word and its blank are replaced by nothing, so the subject now starts with SKIP.][apart]][apart-steps]

[![Each time round, the statement at take captures the first word of line and removes it with its blank, so line gets shorter. When line is the null string the match fails, and the loop is over.][replacement-apart-loop]][replacement-apart-loop-steps]

The first picture shows one match of the statement at `take`, and the second shows the whole loop: watch `line` get shorter.

Each time round, `BREAK(' ')` captures the next word, and the word and its blank are replaced by nothing.
When the string is used up, `BREAK` finds no blank, the statement fails, and the loop ends.
`POS(0)` keeps the match at the front of the string.

The second statement joins a blank to the end of the line, so that the last word is found like the others.

The loop uses its string up.
When the string is still needed afterwards, take a copy apart.

Between the match and the goto back, the loop can do anything with the piece.
This one counts the hops of a round.

```snobol4
  round = 'HOP SKIP HOP JUMP HOP' ' '
  hops = 0
next_move  round ? POS(0) BREAK(' ') . move ' ' =  :F(counted)
  hops = IDENT(move, 'HOP') hops + 1  :(next_move)
counted  OUTPUT = hops ' hops'
```

```text
3 hops
```

A label can stand in a program once.
In a solution with several sections, every loop needs a label that no other section uses, and `done` is the label at the end of the stub.

With `SPAN(' ')` in place of the `' '`, the loop takes any number of blanks between two words.

In a sentence the words are not parted by blanks alone.
A `BREAK` and a `SPAN` with the same set, the letters, go from word to word whatever lies between them, and the line needs no blank at its end.

```snobol4
  letters = &UCASE
  line = 'HOP, SKIP AND JUMP!'
each  line ? BREAK(letters) SPAN(letters) . word =  :F(listed)
  OUTPUT = word  :(each)
listed
```

```text
HOP
SKIP
AND
JUMP
```

## A replacement that fails

The statement fails when the pattern does not match, and also when the new piece cannot be worked out.
A guard in front of the new piece makes a replacement that happens only when a test holds.

```snobol4
  chant = 'HOP HOP HOP'
  limit = 0
  chant ? 'HOP' . found = GT(limit, 0) 'SKIP'  :S(skip)
  OUTPUT = 'Nothing was replaced: ' chant
  OUTPUT = 'But the capture was made: ' found
skip
```

```text
Nothing was replaced: HOP HOP HOP
But the capture was made: HOP
```

The captures are assigned as soon as the match has succeeded, before the new piece is worked out.

## The statement in full

The replacement statement is the full form of the SNOBOL4 statement, and the other statements are that form with parts left out.

| Statement | Parts |
| --- | --- |
| `subject ? pattern = value` | replacement: everything |
| `subject ? pattern` | pattern match: no new piece |
| `variable = value` | assignment: no pattern |
| `subject` | a test or a call on a line of its own: no pattern and no new piece |
| nothing at all | a line that holds only a label, or only a goto |

Each of them may have a label in front and a goto behind.

`REPLACE`, the function, swaps single characters throughout a string, and it cannot make a string longer or shorter.
A replacement statement swaps one piece of any length for another, once.

[concept-loops]: /tracks/snobol4/concepts/loops
[concept-capturing]: /tracks/snobol4/concepts/capturing
[first]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/replacement-first-light.svg
[first-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/replacement-first-light.svg#f0
[strip]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/replacement-strip-light.svg
[strip-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/replacement-strip-light.svg#f0
[capital]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/replacement-capital-light.svg
[capital-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/replacement-capital-light.svg#f0
[apart]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/replacement-apart-light.svg
[apart-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/replacement-apart-light.svg#f0
[replacement-every]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/replacement-every-light.svg
[replacement-every-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/replacement-every-light.svg#f0
[replacement-apart-loop]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/replacement-apart-loop-light.svg
[replacement-apart-loop-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/replacement-apart-loop-light.svg#f0
