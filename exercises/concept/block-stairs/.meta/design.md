# Design

## Goal

The goal of this exercise is to teach the student how to write a loop in SNOBOL4.

## Learning objectives

- Know that a loop is a label, a test, and a goto back.
- Know the guarded step, which counts and tests in one statement.
- Know how to gather a string in a loop, and how to keep a separator from its ends.
- Know how to loop until a test fails, without a fixed number of turns.
- Know how to walk along a string with a counter and `SUBSTR`.
- Know that variables keep their values between tests, so a loop's variables need first values.
- Know that the labels of a section must be its own.
- Know `&STLIMIT`, which finds the loop that does not stop.

## Out of scope

- Loops that end when a pattern match or a read fails; the `replacement` concept has the first of them.
- Nested loops, which the about page describes.

## Concepts

The Concepts this exercise unlocks are:

- `loops`: know how to build a counting loop and a loop that runs until a test fails; know how to gather a result.

## Prerequisites

- `gotos`: know labels and the conditional gotos.
- `null-string`: know that a string is built up from the null string, and the one-argument `DIFFER`.

## The story

The story was written for this track.
Task 1 gathers a string, task 2 runs until its test fails, and task 3 walks along a string.
Task 3 is not on the page of the introduction: the student puts the counting loop together with `SIZE` and `SUBSTR`, which the `strings` concept taught.

An earlier version asked first for the number of blocks in stairs of a given number of steps.
That task was dropped: it is passed without a loop by `steps * (steps + 1) / 2`.
The pictures of task 3 are not all stairs, so that no formula stands in for the loop there.

Task 2 has a pile with no blocks in it, which a loop with its test at the bottom gets wrong.
Its answer is a line with two numbers, so that the right answer for the empty pile is not a 0, which an empty stub would pass.
