# About

A string is a sequence of characters, of any length.
SNOBOL4 was built around strings: it joins them with a blank, takes them apart with patterns, and has functions for the things you do with them most often.

A string is a value, like a number.
No function changes the string it is given: it returns a new one.

## Writing a string

A string is written between single quotes or between double quotes.
There are no escape sequences, so use the other kind of quote to put a quote inside a string, and the function `CHAR` for a character that you cannot type.
`CHAR(10)` is the newline, and `CHAR(9)` is the tab.

```snobol4
  OUTPUT = "It is Ada's turn."
  OUTPUT = 'hop' CHAR(10) 'skip' CHAR(10) 'jump'
```

```text
It is Ada's turn.
hop
skip
jump
```

## Length

`SIZE` gives the length of a string.
Given a number, it turns the number into a string first.

```snobol4
  game = 'HOPSCOTCH'
  OUTPUT = SIZE(game)
  OUTPUT = SIZE('')
  OUTPUT = SIZE(1234)
  OUTPUT = SIZE ('HOPSCOTCH')
```

```text
9
0
4
HOPSCOTCH
```

The last answer is a mistake that gives no error.
With a blank behind it, `SIZE` is a variable that holds the null string, and the string in parentheses is joined to it.
Write the name of a function directly against its `(`.

## Parts of a string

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
Two edges are worth knowing.
A length of 0 counts as no length at all, so it gives the rest of the string and not the null string.
And the position directly behind the last character is still inside: from there, the part is the null string.

```snobol4
  game = 'HOPSCOTCH'
  OUTPUT = SUBSTR(game, 7, 5)
  OUTPUT = SUBSTR(game, 4, 0)
  OUTPUT = '[' SUBSTR(game, 10) ']'
```

```text
SCOTCH
[]
```

The first of these three statements failed, and printed nothing.
On this track that can cost more than a line of output: when the statement that assigns to `result` fails, `result` keeps the answer of the test before.

`SUBSTR` is the tool for a part whose position you know.
For a part that you have to find, such as the word after a comma, use a pattern: see the [Pattern Matching][concept-pattern-matching] concept.

## Repeating and reversing

`DUPL(string, count)` repeats a string, and `REVERSE` turns one around.
A count of 0 gives the null string, and a count below 0 makes `DUPL` fail.

```snobol4
  OUTPUT = DUPL('hop ', 3) 'and stop'
  OUTPUT = REVERSE('LOOP')
```

```text
hop hop hop and stop
POOL
```

## Trimming and padding

`TRIM` removes the blanks and tabs at the end of a string, and only at the end.

`LPAD` and `RPAD` make a string longer, up to a given length, by adding blanks on the left or on the right.
A third argument gives another character to add.
A string that is already long enough is left alone: it is not cut.

```snobol4
  OUTPUT = '[' TRIM('  hop   ') ']'
  OUTPUT = '[' LPAD('hop', 6) ']'
  OUTPUT = '[' RPAD('hop', 6) ']'
  OUTPUT = LPAD(7, 3, '0')
  OUTPUT = LPAD('hopscotch', 3)
```

```text
[  hop]
[   hop]
[hop   ]
007
hopscotch
```

## Replacing characters

`REPLACE(string, from, to)` goes through a string and swaps single characters.
Each character that occurs in `from` is replaced by the character at the same place in `to`.

```snobol4
  OUTPUT = REPLACE('HOOP', 'H', 'L')
  OUTPUT = REPLACE('LOOP', 'LP', 'PL')
  OUTPUT = REPLACE('HOP,SKIP;JUMP', ',;', '  ')
```

```text
LOOP
POOL
HOP SKIP JUMP
```

In the second statement both letters change at once: every `L` becomes a `P`, and every `P` an `L`.
Two replacements one after the other could not do that.
In the third, two different characters are both replaced by a blank.

`from` and `to` must have the same length, or `REPLACE` fails.
So `REPLACE` cannot remove a character, or put two in the place of one, and it replaces characters, not words.
All of that takes a pattern, as the [Replacement][concept-replacement] concept shows.

## Keywords

A keyword is a name that starts with `&`: a value that SNOBOL4 itself keeps.
`&LCASE` holds the small letters of the alphabet, `&UCASE` the capital letters, and `&DIGITS` the ten digits.
`&ALPHABET` holds every character there is, 256 of them.

With the two alphabets, `REPLACE` turns small letters into capitals, or capitals into small letters.

```snobol4
  OUTPUT = &LCASE
  OUTPUT = &DIGITS
  OUTPUT = REPLACE('Hopscotch', &LCASE, &UCASE)
  OUTPUT = REPLACE('Hopscotch', &UCASE, &LCASE)
```

```text
abcdefghijklmnopqrstuvwxyz
0123456789
HOPSCOTCH
hopscotch
```

## Comparing

`IDENT` and `DIFFER` test whether two strings are the same.
A capital letter and its small letter are different characters.

`LGT(a, b)` succeeds when `a` comes after `b` in the order of the character codes.
In that order the digits come first, then all the capital letters, then all the small ones.
CSNOBOL4 has the rest of the family as well: `LLT`, `LLE`, `LGE`, `LEQ`, and `LNE`.

```snobol4
  OUTPUT = DIFFER('hop', 'Hop') 'hop and Hop are not the same'
  OUTPUT = LGT('skip', 'hop') 'skip comes after hop'
  OUTPUT = LGT('hop', 'Skip') 'and hop comes after Skip'
  OUTPUT = LGT('hops', 'hop') 'and hops comes after hop'
```

```text
hop and Hop are not the same
skip comes after hop
and hop comes after Skip
and hops comes after hop
```

## Putting strings together

Values written side by side, with a blank between them, are joined.
The pieces can be the results of functions, and a function can take the result of another function as its argument.
This statement gives a word its capital letter.

```snobol4
  game = 'hopscotch'
  OUTPUT = REPLACE(SUBSTR(game, 1, 1), &LCASE, &UCASE) SUBSTR(game, 2)
```

```text
Hopscotch
```

And here is a whole program that is made of the functions of this lesson: a score board.

```snobol4
  title = 'Hopscotch'
  OUTPUT = title
  OUTPUT = DUPL('=', SIZE(title))
  OUTPUT = RPAD('Ada', 8, '.') LPAD(12, 3)
  OUTPUT = RPAD('Ben', 8, '.') LPAD(9, 3)
  OUTPUT = RPAD('Cleo', 8, '.') LPAD(11, 3)
END
```

```text
Hopscotch
=========
Ada..... 12
Ben.....  9
Cleo.... 11
```

## Characters outside ASCII

CSNOBOL4 counts bytes.
A letter with an accent, or any other character outside ASCII, takes two bytes or more in UTF-8, so `SIZE('café')` is 5.
`SUBSTR` and `REVERSE` can cut such a character in two.
`&LCASE` and `&UCASE` hold the 26 letters of ASCII only, so `REPLACE('café', &LCASE, &UCASE)` gives `CAFé`.

## Other SNOBOL4 systems

`SIZE`, `DUPL`, `TRIM`, `REPLACE`, `IDENT`, `DIFFER`, and `LGT` belong to every SNOBOL4.
`SUBSTR`, `REVERSE`, `LPAD`, `RPAD`, `CHAR`, and the relatives of `LGT` came from SPITBOL, another SNOBOL4 system, and CSNOBOL4 took them over.
A program for another system may have to do without them.

[concept-pattern-matching]: /tracks/snobol4/concepts/pattern-matching
[concept-replacement]: /tracks/snobol4/concepts/replacement
