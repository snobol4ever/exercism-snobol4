# Instructions

Every shop in town has a board over its door, and one painter has painted them all.
Paint does not come off again, so the painter does the sums before the pot is opened, and in this exercise you are going to do them.

The painter paints words on boards with a stencil, so every letter and every blank takes the same room, which the painter calls a place.
Before the brush touches the board, the painter works out where each letter goes.

`input.word` holds the word to paint, and `input.room` holds the number of places on the board.
The word always fits on the board.

## 1. Count the blanks in front of a centered word

The word is painted in the middle of the board, with blanks in front of it and behind it.
When the blanks cannot be shared evenly, the smaller share goes in front.
In the section `front`, assign to `result` the number of blanks in front of the word.

| `input.word` | `input.room` | `result` |
| --- | --- | --- |
| `hopscotch` | `20` | `5` |

## 2. Count the blanks behind a centered word

In the section `behind`, assign to `result` the number of blanks behind the same word.

| `input.word` | `input.room` | `result` |
| --- | --- | --- |
| `hopscotch` | `20` | `6` |

## 3. Count the copies in a border

For a border, the painter paints the word again and again along the board, with one blank between two copies.
Only whole copies are painted, and there is no blank after the last one.
In the section `copies`, assign to `result` the number of copies that fit.

| `input.word` | `input.room` | `result` | The border |
| --- | --- | --- | --- |
| `hop` | `20` | `5` | `hop hop hop hop hop` |

## 4. Count the places that are left over

In the section `left_over`, assign to `result` the number of places that stay empty behind the last copy of the border.

| `input.word` | `input.room` | `result` |
| --- | --- | --- |
| `hop` | `20` | `1` |

## 5. Measure a new board

A new board arrives, and all that is known of it is its width.
`input.board` holds the width of the board in centimeters, and `input.letter` the width of one letter of the stencil, which may have a fraction, such as `7.5`.
In the section `measure`, assign to `result` the number of whole letters that fit on the board, followed by the word `letters`.
When one letter fits, the word is `letter`.

| `input.board` | `input.letter` | `result` |
| --- | --- | --- |
| `100` | `7.5` | `13 letters` |
| `10` | `7.5` | `1 letter` |
