# About

Pattern matching is what SNOBOL4 was made for.
A pattern describes a piece of text, and a pattern match looks for that piece in a string.
Patterns can do everything that regular expressions do and a good deal more, and they are written in the language itself, not in a notation inside a string.

## The pattern match statement

A pattern match is a statement of its own: the string to look in, which is called the subject, then a `?` with a blank on each side, then the pattern.
The statement succeeds when the pattern is found in the subject, and fails when it is not.

```snobol4
  'GRASSHOPPER' ? 'HOP'  :F(none)
  OUTPUT = 'There is a HOP in GRASSHOPPER.'
none
```

```text
There is a HOP in GRASSHOPPER.
```

The simplest pattern is a string, and it matches itself.
A pattern knows nothing of words.
It looks at characters, so it finds the `HOP` that sits in the middle of a longer word.
Capital and small letters are different characters, so `'hop'` is not found in `'GRASSHOPPER'`.

A match is a test, and a goto acts on it, as in the example.
It cannot stand in parentheses as a guard in front of a value: there it gives the piece that it matched, so `('GRASSHOPPER' ? 'HOP') 'yes'` is `HOPyes`.

Both blanks around the `?` are needed.
With a blank in front of it only, as in `'GRASSHOPPER' ?'HOP'`, the statement means something else: it succeeds for every subject, without a message.

Older programs and most books leave the `?` out and write `'GRASSHOPPER' 'HOP'`.
CSNOBOL4 accepts that form, and these lessons always write the `?`.

To find a word whatever its case, turn the subject into capitals first, with the function `REPLACE` of the [Strings][concept-strings] concept.
A number as a subject or as a pattern is turned into a string first, so `1066 ? 66` succeeds.

## The subject is one thing

The subject is the one thing in front of the `?`: a string, a variable, a function call, or an expression in parentheses.
Two strings side by side are not joined there: only the first of them is the subject, and the statement does something that was not meant, without a message.
So a subject that is made of several pieces stands in parentheses, as in `(first ' ' second) ? 'A H'`.

```snobol4
  first = 'HULA'
  second = 'HOOPS'
  first ' ' second ? 'A H'  :S(found)
  OUTPUT = 'Without parentheses: not found.'
found  (first ' ' second) ? 'A H'  :F(none)
  OUTPUT = 'With parentheses: found.'
none
```

```text
Without parentheses: not found.
With parentheses: found.
```

## The scanner

The part of SNOBOL4 that does the matching is called the scanner.
It keeps a cursor, a place between two characters of the subject: cursor 0 is in front of the first character, and in a subject of 10 characters cursor 10 is behind the last.

The scanner first tries the pattern with the cursor at 0.
When the pattern does not match there, it starts again one character further on, and so it goes on until the pattern matches or the subject runs out.
The match it finds is therefore the leftmost one.

This picture shows the scanner at work on the statement `'HULA HOOPS' ? 'HOOP'`.

[![The scanner tries the pattern 'HOOP' at cursor 0, where only the H fits, then at cursor 1, and so on, until it matches at cursor 5.][scan]][scan-steps]

The pictures in these lessons are called bead diagrams, a way of drawing a match that goes back to the designers of SNOBOL4.
The row of boxes is the subject, with the cursor positions numbered under it, and each part of the pattern is a bead on a thread.
Every diagram is drawn from a record of what the scanner of CSNOBOL4 did, step by step, with its shortcuts switched off so that every step shows.
A diagram plays by itself; click it to open it alone, where the two arrows at its top right take you through it one step at a time.

## Alternatives

Two patterns with a `|` between them make a pattern that matches either one.
The `|` needs a blank on each side.
In a diagram, alternatives are drawn one below the other.

```snobol4
  'LOOP THE HOOP' ? 'HOOP' | 'LOOP'  :F(neither)
  OUTPUT = 'A HOOP or a LOOP.'
neither
```

```text
A HOOP or a LOOP.
```

[![At cursor 0 the scanner tries 'HOOP', which fails, and then 'LOOP', which matches. The match is over, and the HOOP further on is never looked at.][alternation]][alternation-steps]

At each start the scanner tries the alternatives in the order in which they are written, and only when all of them have failed there does it move one character on.
Here `'HOOP'` is written first, and there is a `HOOP` in the subject, but the scanner never gets to it.
At cursor 0 `'HOOP'` fails, `'LOOP'` matches, and the match is over.
Where a match starts counts for more than the order of the alternatives.

There can be more than two alternatives: `'HOP' | 'SKIP' | 'JUMP'` matches any of the three.

## One pattern after another

Two patterns side by side, with a blank between them, make a pattern that matches the first and then, where the first stopped, the second.
This is concatenation, as for strings.
In a diagram, the pattern that follows is drawn to the right.

`HOOP` and `LOOP` differ in their first letter only, so the choice can be made there, and the rest written once.

```snobol4
  'LOOP THE HOOP' ? ('H' | 'L') 'OOP'  :F(neither)
  OUTPUT = 'A HOOP or a LOOP.'
neither
```

```text
A HOOP or a LOOP.
```

Concatenation is done before `|`, so alternatives inside a longer pattern need parentheses.
Without them, `'H' | 'L' 'OOP'` would match either a bare `H` or `LOOP`.

Mind the blanks.
A blank between two patterns joins them, and a blank inside the quotes is a character that has to be in the subject.

## Eight words from six beads

Now give every part of the word a choice.
A pattern is a value, so it can be assigned to a variable, and the variable can stand wherever a pattern can.

```snobol4
  word = ('H' | 'L') ('O' | 'OO') ('P' | 'PS')
```

Two choices in each of three places make eight strings, and all eight are English words: `HOP`, `HOPS`, `HOOP`, `HOOPS`, `LOP`, `LOPS`, `LOOP`, and `LOOPS`.
The list has them in the order in which the scanner comes to them.
This one pattern comes back in every lesson about patterns, because a great deal can be seen in it.

```snobol4
  word = ('H' | 'L') ('O' | 'OO') ('P' | 'PS')
  'LOOPS' ? word  :F(none)
  OUTPUT = 'There is one of the eight words in LOOPS.'
none
```

```text
There is one of the eight words in LOOPS.
```

[![In 'LOOPS', the bead 'L' matches and then 'O', but neither 'P' nor 'PS' fits the second O. The scanner goes back, takes 'OO' in place of 'O', and 'P' matches: it has found LOOP.][sequence]][sequence-steps]

Follow the diagram, because it shows how the scanner works.
A bead that matches moves the cursor on, and the scanner goes to the first bead of the next part.
A bead that does not match sends the scanner to the alternative below it.
When no alternative is left, the scanner goes back to the bead that matched last, takes that match back, and tries the alternative below that one.
When the first bead has no alternative left either, the scanner starts again one character further on.

So `'O'` matched, then both `'P'` and `'PS'` failed on the second `O`, and the scanner went back and took `'OO'` in place of `'O'`.

Notice also what was found: `LOOP`, and not `LOOPS`, though `LOOPS` is one of the eight words.
The scanner stops at the first way through the pattern that works, and `'P'` is written before `'PS'`.
From any one position of the cursor, the pattern behaves like the eight words written out as alternatives in the order of the list above, and `LOOP` stands in front of `LOOPS` there.
The order of the alternatives is yours to choose, and it decides what is found.

The subject of the first diagram, matched against the whole pattern in `'HULA HOOPS' ? word`, shows every one of these moves.

[![The H of HULA matches, but no O follows it, and the scanner gives it up. The same happens to the L at cursor 2. At cursor 5 the scanner finds HOOP, after one step back from 'O' to 'OO'.][false-starts]][false-starts-steps]

The `H` of `HULA` matches, but no `O` follows it: a false start, which the scanner has to give up.
The `L` at cursor 2 is another.
Only at cursor 5 does the thread go through all three parts.

## Patterns are values

A variable that holds a pattern can be a part of other patterns, so a large pattern can be built from small ones with names that say what they are.

```snobol4
  first = 'H' | 'L'
  middle = 'O' | 'OO'
  last = 'P' | 'PS'
  word = first middle last
  'WHOOPS' ? word  :F(none)
  OUTPUT = 'There is a word inside WHOOPS.'
none
```

```text
There is a word inside WHOOPS.
```

The same variable can stand in a pattern more than once: `word ' ' word` matches two of the eight words with a blank between them.
A variable that holds a string is a pattern too: after `move = 'HOP'`, the statement `'GRASSHOPPER' ? move` looks for `HOP`.

Take care with the names.
A variable that was never assigned holds the null string, and the null string matches at once, wherever the cursor is.
So a pattern name with a typing mistake in it does not stop the program: `'HICCUP' ? wrod` succeeds, as it would for any subject.

```snobol4
  word = ('H' | 'L') ('O' | 'OO') ('P' | 'PS')
  'HICCUP' ? wrod  :F(none)
  OUTPUT = 'A name that was never assigned matches anything.'
none
```

```text
A name that was never assigned matches anything.
```

A subject with a mistake in its name is the null string too, and nothing but the null string is found in it.

A pattern has a data type of its own: `DATATYPE(word)` is `PATTERN`, and `DATATYPE('HOP')` is `STRING`.
It is built once, by the assignment, and not each time it is used.
So it does not follow later changes to the variables it was built from: after `last = 'D'`, the pattern `word` above still ends in `P` or `PS`, until `word = first middle last` builds it again.
The [Deferred Evaluation][concept-deferred-evaluation] concept has a way to make a pattern look at a variable at the moment of the match.

## The start and the end of the subject

Because the scanner tries every start, a pattern matches wherever it is found: the `HOOP` in `WHOOPS`, the `LOP` in `GALLOPS`, the `HOP` in `GRASSHOPPER`.
Two patterns pin a match to the ends of the subject.
Neither of them takes any characters: each is a test of where the cursor is.

`POS(0)` matches only when the cursor is at 0.
At the front of a pattern it means "the subject starts with".

```snobol4
  'WHOOPS' ? POS(0) 'HOOP'  :S(starts)
  OUTPUT = 'WHOOPS does not start with HOOP.'
starts
```

```text
WHOOPS does not start with HOOP.
```

[![POS(0) holds only at cursor 0, where 'HOOP' does not match, so the whole match fails.][pos]][pos-steps]

`RPOS(0)` matches only when the cursor is at the end, with 0 characters to its right.
At the back of a pattern it means "the subject ends with".

```snobol4
  word = ('H' | 'L') ('O' | 'OO') ('P' | 'PS')
  'LOOPS' ? word RPOS(0)  :F(none)
  OUTPUT = 'LOOPS ends with one of the eight words.'
none
```

```text
LOOPS ends with one of the eight words.
```

[![The scanner finds LOOP as before, but RPOS(0) fails there, because the S is still to come. It goes back once more, takes 'PS' in place of 'P', and now RPOS(0) holds.][rpos]][rpos-steps]

This time the scanner could not stop at `LOOP`: `RPOS(0)` sent it back, and it found `LOOPS`.

With both, the pattern has to match the whole subject: `POS(0) word RPOS(0)` matches the eight words and nothing else.

The bead diagram comes from the book in which the designers of SNOBOL4 described their language, *The SNOBOL4 Programming Language* by Griswold, Poage, and Polonsky.
The book explains the scanner with a pattern of the same build as the word pattern, and with the word `READS`.
With both ends pinned, the scanner has to go back twice before it has the whole word.

```snobol4
  'READS' ? POS(0) ('B' | 'R') ('E' | 'EA') ('D' | 'DS') RPOS(0)  :F(none)
  OUTPUT = 'READS is one of the eight words of this pattern.'
none
```

```text
READS is one of the eight words of this pattern.
```

[![In 'READS' the scanner takes 'R' and 'E', but neither 'D' nor 'DS' fits the A. It goes back, takes 'EA' in place of 'E', and 'D' matches; RPOS(0) fails there, so it goes back once more, takes 'DS', and RPOS(0) holds.][slides-reads]][slides-reads-steps]

The book goes on to a pattern that is built from four smaller ones, each with a name: `p` and then `r`, or `q` and then `s`.
It matches twelve words, from `BED` and `BEARDS` to `ROOT` and `ROOSTS`, and in a diagram each named pattern is a box.

```snobol4
  p = 'BE' | 'BEA' | 'BEAR'
  q = 'RO' | 'ROO' | 'ROOS'
  r = 'DS' | 'D'
  s = 'TS' | 'T'
  'ROOSTS' ? POS(0) (p r | q s) RPOS(0)  :F(none)
  OUTPUT = 'ROOSTS is one of the twelve words.'
none
```

```text
ROOSTS is one of the twelve words.
```

[![The pattern is p and then r, or q and then s. No bead of p fits 'ROOSTS', so the scanner turns to q. After 'RO' and after 'ROO' no bead of s matches, and each time the scanner goes back into q; after 'ROOS' the bead 'TS' matches, and RPOS(0) holds.][slides-roosts]][slides-roosts-steps]

Nothing in `p` fits, so the scanner turns to the second alternative, and there it goes back into `q` twice, for a longer piece each time, until what is left is one of the endings in `s`.

Leaving them out is the commonest mistake with patterns.
A test for "is this one of the eight words" that forgets `POS(0)` and `RPOS(0)` is a test for "is one of the eight words somewhere in this string", and `WHOOPS` passes it.

## A part that may be missing

The null string is a pattern too: it matches without taking a character.
As the last of a row of alternatives it says "or nothing", which makes the part in front of it one that may be missing.
The last part of the word pattern, `('P' | 'PS')`, can be written as a `P` and then an `S` or nothing.

```snobol4
  word = ('H' | 'L') ('O' | 'OO') 'P' ('S' | '')
  'HOOPS' ? POS(0) word RPOS(0)  :F(next)
  OUTPUT = 'HOOPS, with the S.'
next  'HOOP' ? POS(0) word RPOS(0)  :F(none)
  OUTPUT = 'HOOP, without it.'
none
```

```text
HOOPS, with the S.
HOOP, without it.
```

[![Behind 'P' the scanner tries 'S', which fails, because HOOP has ended. The null string below it matches without taking a character, and RPOS(0) holds.][pattern-matching-optional]][pattern-matching-optional-steps]

Write the null alternative last.
The scanner tries the alternatives in order, and the null string always matches, so an alternative behind it gets its turn only when the scanner has to go back.

## What a match does not tell

A match that succeeds says that the pattern is somewhere in the subject.
It does not say which of the eight words was found, or where.
The [Capturing][concept-capturing] concept shows how to get the piece that was matched, and the [Cursor Positions][concept-cursor-positions] concept how to find its place.

~~~~exercism/advanced
The keyword `&ANCHOR`, one of the settings of SNOBOL4 whose names start with `&`, changes the scanner for the whole program.
When it is not zero, the scanner tries cursor 0 only, as if every pattern started with `POS(0)`.
This track leaves `&ANCHOR` at zero and writes `POS(0)` where it is meant, so that each pattern says for itself what it matches.

The scanner has shortcuts, which are called quick scan mode: for one, it does not try a part of a pattern when too little of the subject is left for that part and everything behind it.
The diagrams are recorded with the shortcuts switched off, and the [Capturing][concept-capturing] and [Backtracking][concept-backtracking] concepts say more about them.
~~~~

[concept-strings]: /tracks/snobol4/concepts/strings
[concept-deferred-evaluation]: /tracks/snobol4/concepts/deferred-evaluation
[concept-capturing]: /tracks/snobol4/concepts/capturing
[concept-cursor-positions]: /tracks/snobol4/concepts/cursor-positions
[concept-backtracking]: /tracks/snobol4/concepts/backtracking
[scan]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/pattern-matching-scan-light.svg
[scan-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/pattern-matching-scan-light.svg#f0
[alternation]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/pattern-matching-alternation-light.svg
[alternation-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/pattern-matching-alternation-light.svg#f0
[sequence]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/pattern-matching-sequence-light.svg
[sequence-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/pattern-matching-sequence-light.svg#f0
[false-starts]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/pattern-matching-false-starts-light.svg
[false-starts-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/pattern-matching-false-starts-light.svg#f0
[pos]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/pattern-matching-pos-light.svg
[pos-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/pattern-matching-pos-light.svg#f0
[rpos]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/pattern-matching-rpos-light.svg
[rpos-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/pattern-matching-rpos-light.svg#f0
[pattern-matching-optional]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/pattern-matching-optional-light.svg
[pattern-matching-optional-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/pattern-matching-optional-light.svg#f0
[slides-reads]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/slides-reads-light.svg
[slides-reads-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/slides-reads-light.svg#f0
[slides-roosts]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/slides-roosts-light.svg
[slides-roosts-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/slides-roosts-light.svg#f0
