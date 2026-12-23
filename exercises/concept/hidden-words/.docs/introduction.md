# Introduction

## Cursor Positions

The scanner keeps its place in the subject with the cursor.
The cursor is a number: the count of characters to its left.
Cursor 0 is in front of the first character, and in `HOPSCOTCH`, which has 9 characters, cursor 9 is behind the last.

The patterns of this concept work with that number.
They count characters, and pay no attention to what the characters are.

### Watching the cursor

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

### Counting characters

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

### Moving to a position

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

### Fields in columns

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
A pattern that cuts at blanks, with `BREAK(' ')`, would take `PEA` for the soup and `SOUP  RYE BREAD` for the bread.

### Numbers and strings from variables

The number in the parentheses can be a variable or a sum: `LEN(count - 2)`, `TAB(start + 3)`.
It must not be negative: that is an error, not a failure.

A variable that holds a string can stand in a pattern where the string could: after `hidden = 'HOP'`, the pattern `@start hidden` finds `HOP`.

| Pattern | What it does |
| --- | --- |
| `@name` | assigns the cursor to `name`, and takes no character |
| `LEN(n)` | takes the next `n` characters |
| `TAB(n)` | takes everything from the cursor up to cursor `n` |
| `REM` | takes everything from the cursor to the end |

[at]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/cursor-positions-at-light.svg
[at-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/cursor-positions-at-light.svg#f0
[len]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/cursor-positions-len-light.svg
[len-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/cursor-positions-len-light.svg#f0
[tab]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/cursor-positions-tab-light.svg
[tab-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/cursor-positions-tab-light.svg#f0
[columns]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/cursor-positions-columns-light.svg
[columns-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/cursor-positions-columns-light.svg#f0
[cursor-positions-watch]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/cursor-positions-watch-light.svg
[cursor-positions-watch-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/cursor-positions-watch-light.svg#f0
