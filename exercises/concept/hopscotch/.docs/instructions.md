# Instructions

Ada, Ben, and Cleo have chalked a court on the pavement, and they argue about every round.
In this exercise you are going to keep the score sheet of their hopscotch game, so that the sheet can settle it.

A player starts at the line, makes a row of moves over the squares, and ends at home.
The scorer writes each round down as words with one blank between them: `go` at the start, then the moves, and `home` at the end.
There are three moves: `hop`, `skip`, and `jump`.

```text
go hop skip hop jump home
```

In every section, the variable `input.round` holds what the scorer wrote for one round.

## 1. Check a round

A proper round is `go`, then any number of moves in any order, and then `home`.
A player who is called back at once makes no move at all, and `go home` is a proper round too.
In the section `is_round`, assign the word `yes` to `result` when `input.round` is a proper round, and the word `no` when it is not.

| `input.round` | `result` |
| --- | --- |
| `go hop skip jump home` | `yes` |
| `go hop skip` | `no` |
| `go hop twirl home` | `no` |

## 2. List the moves of a round

The players want the moves alone, without the `go` and the `home`.
In the section `moves`, assign to `result` what stands between the `go` at the front and the `home` at the back, without the blanks around it.
For a round without a move, assign the word `none`.

| `input.round` | `result` |
| --- | --- |
| `go hop skip jump home` | `hop skip jump` |
| `go home` | `none` |

## 3. Find a skip and the double jump after it

The hardest thing in the game is a double jump, two jumps in a row, that comes after a skip, however many moves lie between the two.
In the section `skip_to_double`, assign to `result` the stretch of the round that starts with its first `skip` and ends with the first double jump after that.
When no double jump comes after a skip, assign the word `none`.

| `input.round` | `result` |
| --- | --- |
| `go skip hop jump jump home` | `skip hop jump jump` |
| `go skip jump hop jump jump home` | `skip jump hop jump jump` |
| `go jump jump hop skip home` | `none` |

## 4. List the moves before the last jump

After the last jump of a round the player has only hops and skips to do, and the players call that the easy part.
In the section `before_last_jump`, assign to `result` the moves that come before the last `jump` of the round.
Every round of this task has a jump, and at least one move in front of its last jump.

| `input.round` | `result` |
| --- | --- |
| `go skip jump hop jump hop home` | `skip jump hop` |
| `go hop jump skip skip home` | `hop` |

## 5. Read the note on a jump

Now and then the scorer adds a note in parentheses behind a move, and a note can have a note of its own inside it.

```text
go hop (left foot) jump (both feet (well done)) home
```

In the section `jump_note`, assign to `result` what the scorer noted on a jump: what is inside the parentheses behind the first `jump` that has a note.
When no jump has a note, assign the word `none`.
The scorer sometimes forgets to close a note, and such a note does not count.

| `input.round` | `result` |
| --- | --- |
| `go hop (left foot) jump (both feet (well done)) home` | `both feet (well done)` |
| `go jump hop (slowly) jump (at last) home` | `at last` |
| `go hop (left foot) skip jump home` | `none` |
