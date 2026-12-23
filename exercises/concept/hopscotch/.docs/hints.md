# Hints

## General

- For the yes-or-no task, give `result` the word `no` first. Then add a pattern match that leaves the section with `:F(done)` when it fails, and after it a statement that changes the answer.
- When a match fails, nothing is assigned. For a task that answers `none`, give `result` that word first, and let the pattern capture into `result`.
- A pattern can be kept in a variable and used as a part of a larger pattern.
- To see what your pattern tries, put `$ OUTPUT` behind a part of it for a while: it prints every piece that the part takes.
- The tutorial has sections on [ARBNO][arbno] and on [other primitive patterns][primitive].

## 1. Check a round

- `ARBNO(pattern)` matches the pattern any number of times, and that includes no times.
- The pattern inside `ARBNO` can be a set of alternatives, and it can have the blank after a move in it.
- The round has to be proper from its first character to its last.

## 2. List the moves of a round

- `ARB` matches anything, and takes as little as it can.
- Pin the pattern at both ends, so that the `home` it finds is the one at the very back.
- The blanks next to `go` and `home` can be part of the strings that the pattern looks for.

## 3. Find a skip and the double jump after it

- This pattern may match anywhere in the round, and the scanner finds the first place where it does.
- A double jump is one string, with a blank in the middle.
- `ARB` between two strings takes as little as it can; when what follows it does not fit, it takes more.
- To capture what several parts of a pattern matched together, put them in parentheses, with the capture behind the closing one.

## 4. List the moves before the last jump

- `ARB` stops at the first `jump` that lets the rest of the pattern match. Say what the rest of a round looks like after its last jump, and no earlier jump will do.
- After the last jump come only hops and skips, any number of them, and then `home`, where the round ends.
- This is task 1 again, with one move fewer to choose from.

## 5. Read the note on a jump

- `BAL` matches a piece of text in which the parentheses are balanced.
- Put it between a `'('` and a `')'`, and capture what it matched.
- The note stands behind a `jump`: that word, and the blank behind it, belong in the pattern too.

[arbno]: https://www.regressive.org/snobol4/docs/burks/tutorial/ch7.htm#7.1
[primitive]: https://www.regressive.org/snobol4/docs/burks/tutorial/ch7.htm#7.4
