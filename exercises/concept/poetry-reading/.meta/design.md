# Design

## Goal

The goal of this exercise is to teach the student to read a file, and to let them write the whole small program that the syllabus has been leading to: read the lines, take them apart, count or choose, and answer.

## Learning objectives

- Know how to open a file for reading with `INPUT(.name, unit, , file)`, and how to tell that it could not be opened.
- Know the read loop, which ends when the read fails, and that an empty line is not the end.
- Know that every use of the variable reads a line, and copy the line before working with it.
- Know `&TRIM` for the blanks at the end of a line.
- Know how to put the loop that takes a string apart inside the loop that reads.
- Know `ENDFILE` and `DETACH`, and why a solution on this track opens the file at its top and closes it at its end.

## Out of scope

- `INPUT` from the keyboard: the tests have none.
- Writing a file with `OUTPUT`, and the option `'A'`: the tests cannot look at a file, and the folder of a solution may be read-only.
  The concept's about page describes both.
- `REWIND`, which the introduction names: opening the file again does its work here.
- Tables: counting one word needs a counter and no more.

## Concepts

The Concepts this exercise unlocks are:

- `input-output`: know how to read a file line by line.

## Prerequisites

- `replacement`: know the loop that takes a string apart, and with it patterns, captures, loops, gotos, and the string functions.

## The data

The two poems, `garden.txt` and `kite.txt`, are original, and are listed as `editor` files in `.meta/config.json`, so that the student sees them and the test runner has them beside the solution.
Every test names its file in `input.file`, so a solution has to read the file that it is given.

- The first letters of the lines spell `LOOPHOLE` in `garden.txt` (`LOOP` in the first verse and `HOLE` in the second) and `HOPS` in `kite.txt`: words from the pattern lessons.
- `garden.txt` has an empty line between its verses, which catches a loop that takes an empty value for the end of the file.
- The second line of `kite.txt` ends in three blanks, on purpose.
  Do not let an editor take them away: they catch a solution that does not trim.
- `they` stands twice in `garden.txt`, and `kite` holds `it`, which catches a count that matches a pattern in place of comparing words.
- `One by one` is in `garden.txt` for the count that must not mind capitals.
- `nowhere.txt` does not exist, on purpose.

## The tests

The cases are in an order that catches what a run leaves behind: a count that is not set back, and a file that is not opened again after a test that stopped reading in the middle.
No case expects `0`, which an empty stub would give.

The stub begins with six statements of the tests' own, and has a section `tidy` that the tests call.

- `&STLIMIT = &STCOUNT + 5000` stops a loop that does not end.
  The usual one reads a variable that is not attached, because the solution went on after an `INPUT` that failed.
  Without the limit a run of `test.sno` on the student's own computer would never finish; with it the test ends in `Limit on statement execution exceeded`.
  The exemplar needs fewer than 1000 statements for any test.
- The other five statements look at what the run before left behind, and keep the answer in `put_away`.
  `line = 'free'` followed by `IDENT(line, 'free')` succeeds only when `line` is no longer attached.
  `INPUT(.probe, 20)`, with no file name, succeeds only when unit 20 is still open in the middle of a file; a unit that was read to its end counts as closed, for CSNOBOL4 and so for this check.
- The section `tidy` first reads one line through `line` and compares it with `input.opening`, the first line of the poem, so that an untouched stub, or a solution with another variable, answers `the poem is not open`.
  Then it hands `put_away` to the tests.

So the instructions name the unit, 20, and the variable, `line`.
The first case of `tidy` follows a task that read the poem to its end, and catches a missing `DETACH`; the second follows a task that left its loop in the middle, and catches a missing `ENDFILE` as well, and a solution that tidies up only where a loop ends.

The poem that is not there is the last task.
Task 1 asks for a goto on the statement that opens the poem, which may lead to `done` at first; the cases of task 6 then fail, and do no harm, until the answer `no such poem` is written.
