# Instructions

The summer picnic is two weeks away, and forty families are waiting to hear when it is and what to bring.
In this exercise you are going to write the letters that the neighborhood club sends out.

You are the secretary of the club, and you write one letter for all the families.
The parts that differ from family to family stand in braces.
What stands between a pair of braces is a piece of SNOBOL4: an expression, which your program works out for the family that the letter goes to.

```text
Dear {guest}, we meet on {day}. Please bring {adults + children} chairs.
```

The facts about a family are in four variables, which the stub sets at the start of every test.

| Variable | Value |
| --- | --- |
| `guest` | `Mrs. Ashby` |
| `adults` | `2` |
| `children` | `3` |
| `day` | `Sunday` |

## 1. Work out a piece

In the section `piece`, the variable `input.piece` holds what stands between one pair of braces.
Assign its value to `result`.
When the piece fails, assign the word `nothing`.

| `input.piece` | `result` |
| --- | --- |
| `adults + children` | `5` |
| `GT(children, 2) 'Bring a ball.'` | `Bring a ball.` |
| `GT(children, 5) 'Bring a second car.'` | `nothing` |
| `2*children` | `nothing` |

## 2. Fill in a letter

A letter can have any number of pieces.
In the section `letter`, assign to `result` the letter in `input.letter`, with every piece and its braces replaced by the value of the piece.
A piece that fails leaves nothing behind, not even its braces, and the pieces after it are still filled in.

That gives the secretary a way to write a line that only some families get: a test in front of the words.

| `input.letter` | `result` |
| --- | --- |
| `Dear {guest}, we meet on {day}.` | `Dear Mrs. Ashby, we meet on Sunday.` |
| `See you on {day}.{GT(children, 5) ' Bring a second car.'}` | `See you on Sunday.` |

## 3. Read the card of a family

The club keeps a card for each family.
A card is a row of SNOBOL4 statements with semicolons between them, which give the facts that differ from those of Mrs. Ashby.
A card can also work a new fact out from the others.

```text
guest = 'Ms. Cole'; children = 5; chairs = adults + children
```

In the section `card`, the variable `input.card` holds a card and `input.letter` holds a letter.
Run the statements of the card, and then fill in the letter as in task 2.
A card starts with its first word: join a blank to its front, or `CODE` takes that word for a label.
When the card cannot be compiled, assign the words `no card` to `result`.

| `input.card` | `input.letter` | `result` |
| --- | --- | --- |
| `guest = 'Ms. Cole'; children = 5; chairs = adults + children` | `Dear {guest}, please bring {chairs} chairs.` | `Dear Ms. Cole, please bring 7 chairs.` |
