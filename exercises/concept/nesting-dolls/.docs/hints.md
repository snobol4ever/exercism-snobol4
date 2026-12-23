# Hints

## General

- A `*` in front of a variable in a pattern means: look this variable up when the scanner gets here.
- For a task that answers `none`, give `result` that word first.
- When a pattern with a star looks right and a test still fails, read "Quick scan mode and the star" in the introduction again. `&FULLSCAN = 1` can stand in the section that needs it, or in front of `:($property)`.
- A variable gets its first value in the section that uses it: a pattern that task 2 built is not there for task 4 when a test starts with task 4.
- The tutorial has sections on [unevaluated expressions][unevaluated], on [recursive patterns][recursive], and on [quick scan mode][quickscan].

## 1. Name the smallest doll

- A doll is an opening bracket, a name, then a doll or no doll, and a closing bracket.
- The pattern can name itself with a `*`, as `box` does in the introduction, and `| ''` makes the doll inside one that may be missing.
- `SPAN(&UCASE &LCASE)` matches a run of letters.
- A capture inside the pattern is made once for each doll, from the outside in, so what the variable holds at the end is the name of the innermost doll.
- Capture with `.`, not with `$`: a record that is not a set must leave `result` as it was.
- Match the pattern against the whole record, with `POS(0)` and `RPOS(0)`.

## 2. Check a family set

- Give `result` the word `no` first. Leave the section with `:F(done)` when the match fails, and change the answer after it.
- `ARBNO(pattern)` matches any number of things in a row, and that includes none.
- The pattern inside `ARBNO` can be the deferred pattern itself.
- A doll always takes a bracket, so this `ARBNO` never repeats a pattern that took no character.

## 3. Find the twins

- Twins look like this in a record: `[`, a name, `][`, the same name again, `]`.
- Assign the first name with `$`, so that it is there at once, and ask for it again with a `*`.
- This pattern may match anywhere in the record.
- It uses a value that the same match assigns: that is a case for `&FULLSCAN = 1`.

## 4. Find the doll that holds the twins

- The doll that holds the twins looks like this: `[`, its name, any number of whole dolls, and then the twins of task 3.
- A whole doll, with all that is inside it, is what the pattern of task 2 matches. Build that pattern in this section too.
- Capture the name of the holder with `.`, so that an attempt of the scanner that fails later leaves `result` alone.

[unevaluated]: https://www.regressive.org/snobol4/docs/burks/tutorial/ch5.htm#5.2
[recursive]: https://www.regressive.org/snobol4/docs/burks/tutorial/ch7.htm#7.2
[quickscan]: https://www.regressive.org/snobol4/docs/burks/tutorial/ch7.htm#7.3
