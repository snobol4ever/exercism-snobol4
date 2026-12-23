# Hints

## General

- A pattern match is a statement: the subject, a `?` with a blank on each side, and the pattern.
- For a question, answer `no` first. Then comes a pattern match that leaves the section with `:F(done)` when it fails, and after it a statement that changes the answer to `yes`.
- A match cannot be a guard in front of a value: it needs a statement of its own, and a goto.
- The tutorial has a chapter on [pattern matching][patterns]. It writes a match without the `?`, and the `?` at the start of its example lines is the prompt of the program it uses to try things out.

## 1. Check if a telegram is for a celebration

- A string is a pattern that matches itself, wherever it is in the subject.
- A `|` between two patterns makes a pattern that matches either one, and there can be more than two alternatives.

## 2. Check if a telegram announces a weekend visit

- Patterns side by side must match one after the other.
- The blank between the words is a character of the subject, so it belongs inside the quotes.
- Concatenation is done before `|`: put the alternatives in parentheses.

## 3. Check if a telegram books a room

- The pattern for a day is needed twice. Assign it to a variable, and use the variable twice.
- All seven days end in the same three letters, which can be written once.

## 4. Choose a tray

- `POS(0)` matches only at the start of the subject, and `RPOS(0)` only at its end.
- Two matches, one after the other, sort the telegrams three ways: each match that succeeds leaves the section with the answer that was assigned in front of it.

## 5. Check if a telegram is a distress call

- A pattern with `POS(0)` at its front and `RPOS(0)` at its back has to match the whole subject.
- The alternatives stand between the two, in parentheses.

## 6. Check if somebody is ill

- `'ILL'` alone finds the letters inside `WILL`.
- `POS(0)` and `RPOS(0)` are patterns like any other, so each can be one of two alternatives: a blank, or the end of the telegram.
- There is a second way: a subject may be an expression in parentheses, so a blank can be joined to each end of the telegram before the match.

[patterns]: https://www.regressive.org/snobol4/docs/burks/tutorial/ch4.htm
