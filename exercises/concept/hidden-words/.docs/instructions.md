# Instructions

The puzzle page is the first thing that the readers of the town's magazine turn to, and this week it is about words inside words.
In this exercise you are going to write some code for that page.

Long words often hide short ones: there is a `hop` in `grasshopper`, and a `hole` at the end of `loophole`.
The page has puzzles about such words and a list of last week's winners, and your code checks the answers and writes the announcements.

In the first three sections, the variable `input.word` holds the long word.

## 1. Find where a word hides

In the section `place_of`, the variable `input.hidden` holds a short word.
Assign to `result` the place of the letter at which the short word starts in `input.word`, counting the first letter as 1, or `0` when the short word is not there.

| `input.word` | `input.hidden` | `result` |
| --- | --- | --- |
| `loophole` | `hole` | `5` |
| `loophole` | `hoop` | `0` |

## 2. Take what stands in front

The next puzzle asks what stands in front of the hidden word.
In the section `front_of`, assign to `result` the letters of `input.word` that come before `input.hidden`, or the word `none` when the short word is not there.

| `input.word` | `input.hidden` | `result` |
| --- | --- | --- |
| `sunflower` | `flower` | `sun` |
| `gallops` | `lop` | `gal` |
| `loophole` | `hoop` | `none` |

## 3. Solve a clue

The third puzzle gives a clue to the hidden word: its first letter, its last letter, and the number of its letters.
In the section `clue`, the variables `input.first`, `input.last` and `input.count` hold the clue.
Assign to `result` the first piece of `input.word` that fits the clue, or the word `none` when no piece fits.

| `input.word` | `input.first` | `input.last` | `input.count` | `result` |
| --- | --- | --- | --- | --- |
| `grasshopper` | `s` | `p` | `4` | `shop` |
| `gallops` | `l` | `s` | `4` | `lops` |
| `loophole` | `l` | `p` | `5` | `none` |

In `gallops` the first `l` does not fit, because the four letters from there are `llop`.

## 4. Announce a winner

The winners are kept in a list.

```text
Ada Lake, Hopton Wick       a book token
Ben Marsh, Loop Head on Sea two tickets to the fair
```

A line has the name, then a comma and a blank, and then the town.
The prize starts at the 29th character of the line, and blanks fill the room between the town and the prize.
A name or a town may have blanks of its own.

In the section `winner`, the variable `input.line` holds one line of the list.
Assign to `result` the announcement: the name, the word `of`, the town, the word `wins`, and the prize, with one blank between each two.

For the first line above, `result` is `Ada Lake of Hopton Wick wins a book token`.
