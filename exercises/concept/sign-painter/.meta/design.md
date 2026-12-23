# Design

## Goal

The goal of this exercise is to teach the student how SNOBOL4 does arithmetic, on the numbers that a SNOBOL4 program has most: the lengths of strings.

## Learning objectives

- Know the operators `+`, `-`, `*`, and `/`, and the order they are done in, with `*` before `/`.
- Know that dividing two integers drops the fraction, and how to round a division up.
- Know how to get a remainder with `REMDR`.
- Know that an operator with a real on one side gives a real.
- Know how `CONVERT` turns a real into an integer.
- Know that a number joined to a string becomes a string, and that `result` cannot hold a real.

## Out of scope

- Strings: `SIZE` is the only string function that the lesson and the exercise use.
- Loops: the border is counted, not built.

## Concepts

The Concepts this exercise unlocks are:

- `numbers`: know the two kinds of numbers; know the arithmetic operators and their order; know how integer division rounds; know how to convert a real.

## Prerequisites

- `success-and-failure`: task 5 changes a word with a guard.

## The story

The story was written for this track, and takes the place of Freelancer Rates.
Its numbers count characters, as the numbers of a SNOBOL4 program mostly do, and the stencil makes every character one place wide.

Tasks 1 and 2 are integer division and what it drops.
Tasks 3 and 4 are a quotient and its remainder, and they are not on the page of the introduction: the student has to see that the blanks between the copies make the board one place longer.
Task 4 done from the number of copies, with the division written in place, runs into `*` before `/`.
Task 5 needs a real: the width of a letter has a fraction, the quotient is a real, and `CONVERT` drops what is left of a letter.
Its answer says `1 letter` and not `1 letters`, which takes a guard on the number.

## The tests

No test expects 0, because the tests take a null `result` for 0 and an empty stub would pass it.
So no word fills its board, and no border fills its board.

The answer of task 5 is a string, the number of letters with the word `letters` behind it.
A solution that forgets `CONVERT` then fails with a wrong string; it does not leave a real in `result`, which would be an error in the tests.
The widths in the tests of task 5 are fractions that a binary real holds exactly, so that no answer depends on how a real is kept.
One quotient has a fraction above a half (110 by 7.5), so that rounding to the nearest number fails where dropping the fraction is asked.
