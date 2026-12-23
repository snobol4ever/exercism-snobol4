# About

A string as a pattern matches one fixed piece of text.
Four pattern functions match by the kind of character instead.
Each takes a string as its argument and treats it as a set of characters: what counts is which characters are in it, not their order.

| | One character | A run of characters |
| --- | --- | --- |
| In the set | `ANY(set)` | `SPAN(set)`: one or more, as many as there are |
| Not in the set | `NOTANY(set)` | `BREAK(set)`: none or more, up to a character of the set |

The examples show what each pattern took.

## One character

`ANY` matches a single character out of its set.
With the set `'AEIOU'` it matches a vowel.

```snobol4
  'HULA' ? ANY('AEIOU') . vowel
  OUTPUT = vowel
  'HULA' ? ANY('AEIOU') . vowel RPOS(0)
  OUTPUT = vowel
```

```text
U
A
```

The first statement finds the first vowel.
In the second, `RPOS(0)` makes the scanner give up the `U` and go on to a vowel at the end.

[![ANY('AEIOU') fails at H and takes the U at cursor 1, but RPOS(0) fails there, and the scanner gives the U up. At cursor 3 ANY takes the A, and RPOS(0) holds: vowel gets A.][any]][any-steps]

A choice between single characters is what `ANY` is for.
The first part of the word pattern, `('H' | 'L')`, can be written `ANY('HL')`.

`NOTANY` matches a single character that is not in its set.

```snobol4
  'AUDIO' ? NOTANY('AEIOU') . OUTPUT
```

```text
D
```

`NOTANY` still has to take a character.
It does not mean "nothing from the set here", and at the end of the subject it fails.

```snobol4
  'HOPPER' ? 'P' NOTANY('S') . after  :F(next)
  OUTPUT = 'In HOPPER, a P is followed by ' after '.'
next  'HOP' ? 'P' NOTANY('S') . after  :S(none)
  OUTPUT = 'In HOP, nothing follows the P, and NOTANY has no character to take.'
none
```

```text
In HOPPER, a P is followed by P.
In HOP, nothing follows the P, and NOTANY has no character to take.
```

[![The bead 'P' matches at cursor 2, and then NOTANY('S') fails: the subject has ended, and NOTANY has no character to take.][character-sets-notany]][character-sets-notany-steps]

## A run of characters

`SPAN` matches as many characters from its set as there are in a row, and at least one.

```snobol4
  'QUEUEING' ? SPAN('AEIOU') . run
  OUTPUT = run
```

```text
UEUEI
```

[![SPAN('AEIOU') fails at Q. At cursor 1 it takes all five vowels in a row and stops at N: run gets UEUEI.][span]][span-steps]

The run in `QUEUEING` is five vowels long, and `SPAN` takes all five at once.

A set is not a word.
`SPAN('HOP')` does not look for `HOP`: it takes any run of the letters `H`, `O` and `P`.

```snobol4
  'POOH' ? SPAN('HOP') . OUTPUT
```

```text
POOH
```

## Ready-made sets

The keywords `&DIGITS`, `&UCASE` and `&LCASE` hold the digits, the capital letters and the small letters.
A set is a string, so sets are joined like strings: `SPAN(&UCASE &LCASE)` matches a run of letters of either case.

A pattern that is not pinned with `POS(0)` is found wherever it first fits, and its captures come from there.

```snobol4
  'OPEN 9:30' ? SPAN(&DIGITS) . hour ':' SPAN(&DIGITS) . minute  :F(skip)
  OUTPUT = hour ' hours and ' minute ' minutes'
skip
```

```text
9 hours and 30 minutes
```

[![The scanner finds the first digits at cursor 5; the two SPAN beads take 9 and 30, which go to hour and minute.][time]][time-steps]

## Up to a character

`BREAK` matches everything from the cursor up to the next character of its set, and stops in front of that character.
When the cursor already stands in front of such a character, `BREAK` matches without taking a character.
When no such character lies ahead, it fails.

```snobol4
  'HULA HOOPS' ? POS(0) BREAK(' ') . first ' ' REM . second  :F(skip)
  OUTPUT = second ', ' first
skip
```

```text
HOOPS, HULA
```

[![BREAK(' ') runs up to the blank and stops in front of it, the blank is matched by the string after it, and REM takes the rest: first gets HULA and second gets HOOPS.][break]][break-steps]

`BREAK` does not take the character it stops at.
The pattern behind it has to match that character, as the `' '` does here.

Two of them, with a `SPAN` between, take a short sentence apart into what it is about and what is said of it.

```snobol4
  'IT RUNS.' ? BREAK(' ') . subject SPAN(' ') BREAK('.') . predicate '.'  :F(skip)
  OUTPUT = subject ' | ' predicate
skip
```

```text
IT | RUNS
```

[![BREAK(' ') takes IT and stops before the blank, SPAN(' ') takes the blank, BREAK('.') takes RUNS, and the period matches. When the match has succeeded, subject gets IT and predicate gets RUNS.][slides-it-runs]][slides-it-runs-steps]

The first `BREAK` runs up to the blank, `SPAN` takes the blank, and would take several, and the second `BREAK` runs up to the period.

## The fields of a line

`BREAK` and `SPAN` are how a program takes a line of text apart.
The pattern says what the line looks like, and the captures name its pieces.

A capture takes exactly what its pattern matched, blanks and all.
To leave out the blanks in front of a piece, match them with a `SPAN` of their own, and use `TRIM` for the blanks at its end.

```snobol4
  entry = 'FLOUR:   2 CUPS  '
  entry ? POS(0) BREAK(':') . food ':' SPAN(' ') REM . amount  :F(skip)
  OUTPUT = '[' food ']'
  OUTPUT = '[' TRIM(amount) ']'
skip
```

```text
[FLOUR]
[2 CUPS]
```

[![BREAK(':') takes FLOUR, the colon matches, SPAN(' ') takes the three blanks, and REM takes the rest: 2 CUPS, with the two blanks behind it, which are still to be trimmed.][fields]][fields-steps]

A `BREAK` and a `SPAN` with the same set go from word to word: `SPAN` takes a word, and `BREAK` takes what lies between two words.

```snobol4
  letters = &UCASE
  'HOP, SKIP AND JUMP!' ? SPAN(letters) . first BREAK(letters) . gap SPAN(letters) . second
  OUTPUT = first
  OUTPUT = '[' gap ']'
  OUTPUT = second
```

```text
HOP
[, ]
SKIP
```

[![SPAN takes the word HOP, BREAK takes the comma and the blank that lie in front of the next letter, and the second SPAN takes SKIP.][character-sets-words]][character-sets-words-steps]

## Testing a whole string

To test that a string is made of certain characters only, pin the pattern at both ends.

```snobol4
  'HULA HOOPS' ? POS(0) SPAN(&UCASE) RPOS(0)  :S(one)
  OUTPUT = 'That is not one word.'
one
```

```text
That is not one word.
```

[![SPAN(&UCASE) takes HULA and stops at the blank, so RPOS(0) fails and the whole match fails.][whole]][whole-steps]

Patterns for single characters and for runs go together to describe the shape of a string.
This one is a capital letter, then small letters, and an exclamation mark at the end.

```snobol4
  'Whoops!' ? POS(0) ANY(&UCASE) SPAN(&LCASE) '!' RPOS(0)  :F(calm)
  OUTPUT = 'Somebody shouted one word.'
calm
```

```text
Somebody shouted one word.
```

A whole number is a sign or no sign, and then digits.
The null string as the last alternative says "or nothing".

```snobol4
  number = POS(0) (ANY('+-') | '') SPAN(&DIGITS) RPOS(0)
  '-40' ? number  :F(next)
  OUTPUT = '-40 is a whole number.'
next  '4 BELOW' ? number  :S(none)
  OUTPUT = '4 BELOW is not.'
none
```

```text
-40 is a whole number.
4 BELOW is not.
```

## What these patterns do not do

`SPAN` and `BREAK` each match in one way only.
`SPAN` takes the whole run and never gives a part of it back, and `BREAK` stops at the first character of its set and never goes on to a later one.

That matters as soon as something has to follow them.
The pattern below looks like a test for a word that ends in `S`, and it can never match: when `SPAN` has taken all the letters, no `S` is left for the string behind it.

```snobol4
  'LOOPS' ? POS(0) SPAN(&UCASE) 'S' RPOS(0)  :S(plural)
  OUTPUT = 'No match: SPAN took the S as well.'
plural
```

```text
No match: SPAN took the S as well.
```

`SPAN` needs at least one character.
A run that may be missing is written with a null alternative: `(SPAN(' ') | '')` matches blanks if there are any.

`BREAK` is often given a word in the hope that it will run up to that word.
It runs up to the first character of the set.

```snobol4
  'MEET TRAIN STOP' ? POS(0) BREAK('STOP') . OUTPUT
```

```text
MEE
```

`BREAKX` is a `BREAK` that goes on: when the pattern behind it fails, it runs to the next character of its set and lets the pattern try again there.
Give it the first letter of the word, and put the word behind it.

```snobol4
  'MEET TRAIN STOP' ? POS(0) BREAKX('S') . text 'STOP'  :F(skip)
  OUTPUT = '[' text ']'
skip
```

```text
[MEET TRAIN ]
```

The [Backtracking][concept-backtracking] concept has more patterns that try again with more or with less.

## Sets are strings

The argument of these functions is an ordinary string, and can be built like one.
A character that is in the set twice does no harm, and the order of the characters means nothing: there are no ranges such as `A-Z`, and a `-` in a set is a dash.

The set can be data.
In a game of hangman, the letters that were guessed so far are a set.

```snobol4
  secret = 'GRASSHOPPER'
  guessed = 'HOP'
  secret ? BREAK(guessed) . covered SPAN(guessed) . open  :F(skip)
  OUTPUT = covered ' is still covered, and ' open ' lies open.'
skip
```

```text
GRASS is still covered, and HOPP lies open.
```

The set must not be the null string.
`ANY('')` stops the program, and so does a set whose name has a typing mistake in it, because a variable that was never assigned is the null string.

```snobol4
  'LOOPS' ? SPAN(vowles) . OUTPUT
```

```text
prog.sno:1: Error 4 in statement 1 at level 0
Null string in illegal context
```

## Bytes

CSNOBOL4 works with bytes.
A letter with an accent takes two bytes in UTF-8, and neither of them is in `&UCASE` or `&LCASE`, so these patterns see it as two characters that are not letters.

[concept-backtracking]: /tracks/snobol4/concepts/backtracking
[any]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/character-sets-any-light.svg
[any-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/character-sets-any-light.svg#f0
[span]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/character-sets-span-light.svg
[span-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/character-sets-span-light.svg#f0
[time]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/character-sets-time-light.svg
[time-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/character-sets-time-light.svg#f0
[break]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/character-sets-break-light.svg
[break-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/character-sets-break-light.svg#f0
[fields]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/character-sets-fields-light.svg
[fields-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/character-sets-fields-light.svg#f0
[whole]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/character-sets-whole-light.svg
[whole-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/character-sets-whole-light.svg#f0
[character-sets-notany]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/character-sets-notany-light.svg
[character-sets-notany-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/character-sets-notany-light.svg#f0
[character-sets-words]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/character-sets-words-light.svg
[character-sets-words-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/character-sets-words-light.svg#f0
[slides-it-runs]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/slides-it-runs-light.svg
[slides-it-runs-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/beads/slides-it-runs-light.svg#f0
