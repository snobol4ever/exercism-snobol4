# About

The scanner keeps its place in the subject with the cursor.
The cursor is a number: the count of characters to its left.
Cursor 0 is in front of the first character, and in `HOPSCOTCH`, which has 9 characters, cursor 9 is behind the last.

The patterns of this concept work with that number.
They count characters, and pay no attention to what the characters are.

| Pattern | What it does |
| --- | --- |
| `@name` | assigns the cursor to `name`, and takes no character |
| `LEN(n)` | takes the next `n` characters |
| `TAB(n)` | takes everything from the cursor up to cursor `n` |
| `RTAB(n)` | takes everything from the cursor up to the place that leaves `n` characters |
| `REM` | takes everything from the cursor to the end |
| `POS(n)` | takes no character, and matches only when the cursor is `n` |
| `RPOS(n)` | takes no character, and matches only when `n` characters are left |

## Watching the cursor

`@` in front of a variable is a pattern that matches without taking a character, and assigns the cursor to the variable, at once.
With `OUTPUT` as the variable, it prints the cursor each time the scanner comes by.

```snobol4
  'GRASSHOPPER' ? @OUTPUT 'HOP'
```

```text
0
1
2
3
4
5
```

This is the scanner at work: it tried the pattern at cursor 0, then at cursor 1, and at cursor 5 it found `HOP`.
`@OUTPUT` shows where the scanner is, as `$ OUTPUT` shows what a pattern took, and it is as good a help with a pattern that does not behave.
[![At every start the bead @OUTPUT prints the cursor, and then 'HOP' is tried. It fails at the cursors 0 to 4 and matches at cursor 5.][cursor-positions-watch]][cursor-positions-watch-steps]


With a variable of your own, `@` tells you where something was found.
People count letters from 1, so a word that starts at cursor 5 starts at the sixth letter.

```snobol4
  'GRASSHOPPER' ? @start 'HOP' @stop  :F(skip)
  OUTPUT = 'HOP is letters ' start + 1 ' to ' stop ' of GRASSHOPPER'
skip
```

```text
HOP is letters 6 to 8 of GRASSHOPPER
```

[![At each start the bead @start notes the cursor, and at cursor 5 the bead 'HOP' matches at last; behind it, @stop notes that the cursor is 8.][at]][at-steps]

The variable is set every time the scanner passes the `@`, also in the attempts that fail.
What it holds after the match is the value from the attempt that succeeded.

The two numbers are enough to point at what was found.
Under the line goes a second line: as many blanks as there are characters in front of the piece, and then a mark for each character of the piece.

```snobol4
  line = 'A GRASSHOPPER IN THE GRASS'
  line ? @start 'HOP' @stop  :F(skip)
  OUTPUT = line
  OUTPUT = DUPL(' ', start) DUPL('^', stop - start)
skip
```

```text
A GRASSHOPPER IN THE GRASS
       ^^^
```

The two numbers are ordinary integers, and their difference is the length of what was found, whatever pattern found it.

## Counting characters

`LEN(n)` matches the next `n` characters, whatever they are.
It fails when fewer than `n` are left.

The function `SUBSTR` cuts a piece out of a string by numbers: `SUBSTR('HOPSCOTCH', 1, 3)` is `HOP`.
`LEN(3)` takes the same three letters inside a pattern.

```snobol4
  'HOPSCOTCH' ? POS(0) LEN(3) . front  :F(skip)
  OUTPUT = front
skip
```

```text
HOP
```

Inside a pattern, a count can stand between things that are known, and that is more than a function can do.
A crossword asks for a word of four letters that starts with `H` and ends with `P`.

```snobol4
  clue = POS(0) 'H' LEN(2) 'P' RPOS(0)
  'HOOP' ? clue  :F(next)
  OUTPUT = 'HOOP fits'
next  'HOPS' ? clue  :S(skip)
  OUTPUT = 'HOPS does not fit'
skip
```

```text
HOOP fits
HOPS does not fit
```

[![The bead 'H' matches, LEN(2) takes the two letters after it without looking at them, 'P' matches, and RPOS(0) finds the end of the word.][len]][len-steps]

`LEN(1)` is any one character.
This statement finds the letters that stand on each side of the `HOP` in `GRASSHOPPER`.

```snobol4
  'GRASSHOPPER' ? LEN(1) . before 'HOP' LEN(1) . after  :F(skip)
  OUTPUT = before ' and ' after
skip
```

```text
S and P
```

## Moving to a position

`TAB(n)` matches everything from the cursor up to cursor `n`.
It moves the cursor to a place, where `LEN` moves it by a distance.
Two of them in a row cut a string at two places, and `REM` takes what is left.

```snobol4
  'GRASSHOPPER' ? POS(0) TAB(5) . front TAB(8) . middle REM . back  :F(skip)
  OUTPUT = front '-' middle '-' back
skip
```

```text
GRASS-HOP-PER
```

[![TAB(5) takes GRASS, TAB(8) takes the letters from cursor 5 to cursor 8, HOP, and REM takes the rest, PER.][tab]][tab-steps]

`TAB(n)` fails when the cursor is already beyond `n`, and when the subject has fewer than `n` characters.

`RTAB(n)` counts from the other end: it matches everything from the cursor up to the place that leaves `n` characters.
So it finds the back of a word however long the word is.

```snobol4
  'LOOPS' ? POS(0) RTAB(1) . stem REM . ending  :F(skip)
  OUTPUT = stem ' + ' ending
skip
```

```text
LOOP + S
```

[![RTAB(1) takes everything but the last character, LOOP, and REM takes that last character, S.][rtab]][rtab-steps]

`REM` is the same as `RTAB(0)`.

## Checking a position

`POS(n)` and `RPOS(n)` take no character.
They only check: `POS(n)` holds when the cursor is `n`, and `RPOS(n)` when `n` characters are left.
`POS(0)` and `RPOS(0)` are the common cases, but any number will do.

`TAB(n)` and `POS(n)` are easy to confuse.
`TAB(n)` moves the cursor to `n`.
`POS(n)` moves nothing: it waits until the scanner, trying one start after another, brings the cursor to it.

```snobol4
  'HOOPS' ? @OUTPUT POS(3) REM . rest
  OUTPUT = rest
```

```text
0
1
2
3
PS
```

[![POS(3) fails at cursor 0, at cursor 1 and at cursor 2. At cursor 3 it holds, and REM takes the rest, PS.][pos]][pos-steps]

In the middle of a pattern, a check says where the part in front of it must have stopped.
`SPAN` knows the kind of character and `LEN` knows the count; with a check behind it, `SPAN` knows both.
Here the first word of a line has to be exactly four letters long.

```snobol4
  four = POS(0) SPAN(&UCASE) POS(4) ' '
  'HOOP SKIRT' ? four  :F(next)
  OUTPUT = 'The first word of HOOP SKIRT has four letters.'
next  'HOOPS AND STICKS' ? four  :S(skip)
  OUTPUT = 'The first word of HOOPS AND STICKS has not.'
skip
```

```text
The first word of HOOP SKIRT has four letters.
The first word of HOOPS AND STICKS has not.
```

## Fields in columns

Some text is laid out in columns: each piece starts at a fixed place, and blanks fill the room between.
`TAB` cuts such a line where the columns begin, and a blank inside a piece does no harm.

```snobol4
  line = 'MONDAY    PEA SOUP  RYE BREAD'
  line ? POS(0) TAB(10) . day TAB(20) . soup REM . bread  :F(skip)
  OUTPUT = TRIM(day) ': ' TRIM(soup) ' with ' bread
skip
```

```text
MONDAY: PEA SOUP with RYE BREAD
```

[![TAB(10) takes MONDAY and the blanks behind it, TAB(20) takes PEA SOUP with the blank inside it and the blanks behind it, and REM takes RYE BREAD.][columns]][columns-steps]

`TRIM` removes the blanks that fill a column.

This is work that the patterns of the Character Sets concept cannot do.
`BREAK(' ')` stops at the first blank, and it cannot tell the blank inside `PEA SOUP` from the blanks between two columns.

```snobol4
  line = 'MONDAY    PEA SOUP  RYE BREAD'
  line ? POS(0) BREAK(' ') . day SPAN(' ') BREAK(' ') . soup SPAN(' ') REM . bread  :F(skip)
  OUTPUT = day ': ' soup ' with ' bread
skip
```

```text
MONDAY: PEA with SOUP  RYE BREAD
```

## Counting from the back

A pattern that ends with `RPOS(0)` can find the last characters of a subject, and so can `RTAB`.
They get there in different ways.

`'GRASSHOPPER' ? LEN(3) . middle LEN(3) . back RPOS(0)` finds `HOP` and `PER`, but nothing in it counts from the back.
The scanner tries start after start, six of them, and only the start that leaves exactly six characters lets `RPOS(0)` hold.
`'GRASSHOPPER' ? RTAB(6) LEN(3) . middle LEN(3) . back` goes straight to the place, at the first start.

## The numbers

The number in the parentheses can be a variable or a sum: `LEN(count - 2)`, `TAB(start + 3)`.
It is looked up when the pattern is built.
A variable that holds a string can stand in a pattern where the string could: after `hidden = 'HOP'`, the pattern `@start hidden` finds `HOP`.
The [Deferred Evaluation][concept-deferred-evaluation] concept shows how a pattern can use a number that the same match has just found.

`LEN(0)` matches without taking a character.
A negative number is an error, not a failure: the program stops with the message `Negative number in illegal context`.

## Pinning

`TAB` and `RTAB` go to a place in the subject, so they stop at the same place wherever the scanner starts.
A pattern made of them still wants its `POS(0)`.
Without it, a match that fails is tried again from every start, to no purpose: `'GRASSHOPPER' ? TAB(5) 'HIP'` is tried at seven starts, and with `POS(0)` in front `TAB(5)` is tried once.

## Counting, or following the text

Use these patterns when the layout of the text is fixed: columns, the last letters of a word, a place that an `@` has found.

When a piece ends at a comma or at a blank, `BREAK` and `SPAN` describe it better, because they follow the text and not the count.

For one piece cut out of one string by numbers, `SUBSTR` is shorter.
The patterns earn their place when a count stands beside something else: a letter that must be there, a kind of character, the end of the subject, or several pieces cut in one statement.

[concept-deferred-evaluation]: /tracks/snobol4/concepts/deferred-evaluation
[at]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/cursor-positions-at-light.svg
[at-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/cursor-positions-at-light.svg#f0
[len]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/cursor-positions-len-light.svg
[len-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/cursor-positions-len-light.svg#f0
[tab]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/cursor-positions-tab-light.svg
[tab-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/cursor-positions-tab-light.svg#f0
[rtab]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/cursor-positions-rtab-light.svg
[rtab-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/cursor-positions-rtab-light.svg#f0
[columns]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/cursor-positions-columns-light.svg
[columns-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/cursor-positions-columns-light.svg#f0
[pos]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/cursor-positions-pos-light.svg
[pos-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/cursor-positions-pos-light.svg#f0
[cursor-positions-watch]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/cursor-positions-watch-light.svg
[cursor-positions-watch-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/cursor-positions-watch-light.svg#f0
