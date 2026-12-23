# Introduction

## Strings

A string is a sequence of characters, of any length, written between single quotes or between double quotes.
SNOBOL4 was built around strings, and it has functions for the things you do with them most often.

A string function never changes the string it is given: it returns a new one.

### Length

`SIZE` gives the length of a string.

```snobol4
  game = 'HOPSCOTCH'
  OUTPUT = SIZE(game)
  OUTPUT = SIZE ('HOPSCOTCH')
```

```text
9
HOPSCOTCH
```

The second answer is a mistake that gives no error.
With a blank behind it, `SIZE` is a variable that holds the null string, and the string in parentheses is joined to it.
Write the name of a function directly against its `(`.

### Parts of a string

`SUBSTR(string, position, length)` gives a part of a string.
The first character is at position 1.
Without a length, the part runs to the end of the string.

```snobol4
  game = 'HOPSCOTCH'
  OUTPUT = SUBSTR(game, 1, 3)
  OUTPUT = SUBSTR(game, 5, 3)
  OUTPUT = SUBSTR(game, 4)
```

```text
HOP
COT
SCOTCH
```

`SUBSTR` fails when the part does not lie inside the string.
A part that starts directly behind the last character is still inside: it is the null string.

### Repeating

`DUPL(string, count)` repeats a string.

```snobol4
  OUTPUT = DUPL('hop ', 3) 'and stop'
```

```text
hop hop hop and stop
```

### Trimming

`TRIM` removes the blanks and tabs at the end of a string.

```snobol4
  OUTPUT = '[' TRIM('hop   ') ']'
```

```text
[hop]
```

### Replacing characters

`REPLACE(string, from, to)` goes through a string and swaps single characters.
Each character that occurs in `from` is replaced by the character at the same place in `to`.

```snobol4
  OUTPUT = REPLACE('HOOP', 'H', 'L')
  OUTPUT = REPLACE('LOOP', 'LP', 'PL')
```

```text
LOOP
POOL
```

In the second statement both letters change at once: every `L` becomes a `P`, and every `P` an `L`.
`from` and `to` must have the same length, or `REPLACE` fails.

### Keywords

A keyword is a name that starts with `&`: a value that SNOBOL4 itself keeps.
`&LCASE` holds the small letters of the alphabet, `&UCASE` the capital letters, and `&DIGITS` the ten digits.
With the two alphabets, `REPLACE` turns small letters into capitals, or capitals into small letters.

```snobol4
  OUTPUT = &LCASE
  OUTPUT = REPLACE('Hopscotch', &LCASE, &UCASE)
  OUTPUT = REPLACE('Hopscotch', &UCASE, &LCASE)
```

```text
abcdefghijklmnopqrstuvwxyz
HOPSCOTCH
hopscotch
```

### Putting strings together

Values written side by side, with a blank between them, are joined, and the pieces can be the results of functions.
A function can also take the result of another function as its argument.

```snobol4
  game = 'HOPSCOTCH'
  OUTPUT = SUBSTR(game, 1, 3) ' and ' SUBSTR(game, 4)
  title = 'Hopscotch'
  OUTPUT = title
  OUTPUT = DUPL('=', SIZE(title))
```

```text
HOP and SCOTCH
Hopscotch
=========
```
