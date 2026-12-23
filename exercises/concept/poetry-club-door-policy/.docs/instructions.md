# Instructions

A friend has told you about a secret poetry club, and you would like to go to one of its evenings.
The club has two doors, and each door has a guard who lets in only those who know the ritual.

At the front door, the guard recites a poem, one line at a time.
You answer each line with its first letter.
The letters spell a word, and that word, written properly, is the password.

At the back door, the guard also recites a poem, and there you answer each line with its last letter.

At either door you knock before you speak.

## 1. Get the first letter of a line

In the section `front_door_response`, the variable `input.line` holds a line of the poem.
Assign to `result` the first letter of the line.

| `input.line` | `result` |
| --- | --- |
| `Tall in the hall` | `T` |

## 2. Write the password

In the section `front_door_password`, `input.word` holds the word that your answers spelled, with its letters capital or small as they came.
Assign to `result` the password: the word with its first letter as a capital and the rest in small letters.

| `input.word` | `result` |
| --- | --- |
| `TREE` | `Tree` |

## 3. Get the last letter of a line

In the section `back_door_response`, `input.line` holds a line of the poem.
The guard is not careful with the paper, so there may be blanks after the last letter.
Assign to `result` the last letter of the line.

| `input.line` | `result` |
| --- | --- |
| `Bread on the shelf` followed by two blanks | `f` |

## 4. Knock on the door

The club's knock is the last part of the ritual: one knock for every letter of the password.
In the section `knocks`, `input.word` holds the password.
Assign to `result` the word `knock` once for each letter, with one blank between two knocks, and no blank after the last one.

| `input.word` | `result` |
| --- | --- |
| `Tree` | `knock knock knock knock` |
