# Design

## Goal

The goal of this exercise is to teach the student how to reach the program's own variables and labels through their names in SNOBOL4.

## Learning objectives

- Know that `$` in front of a string gives the variable with that name.
- Know how to assign through a name.
- Know how to make a name from parts.
- Know how to follow two names in a row with `$$`, also on the left of an assignment.
- Know that `$` of the null string is an error, and how to guard against it.
- Know how to hand a variable to a function by its name.
- Know how to go to a label by its name, and that the stubs of the track do so.

## Out of scope

- The name operator `.`, `NRETURN`, `APPLY` and `LABEL`, which the concept's about page describes.
- Names that are not valid in a program, and the question of capital and small letters.

## Concepts

The Concepts this exercise unlocks are:

- `indirection`: know how to read, assign, and jump through a name that is made while the program runs.

## Prerequisites

- `functions`: task 4 completes a function that is handed a name, and task 5 calls it in a loop that takes a list apart.
  With it come `replacement`, for that loop, and `null-string`, for the test of a free line.

## The stub

The board is a set of variables that have the names of the subscribers, and each holds the name of another subscriber or nothing.
So every value on the board is itself a name, and no task uses `$` to number variables, which is the work of an array.
The upper part of the stub sets the board and the night list, and it runs at the start of every test, because variables keep their values from one test to the next.

The functions `show` and `board` are given: they turn the board into a string, because the tests can only compare `result`.
The function `hang_up` is given as a skeleton, so that the stub runs before the student has written its body.

Tasks 2, 4 and 5 ask for more than the introduction shows.
Task 2 has to read through a name before it writes through two, and its answer for a busy line shows the board, so that a solution that has changed the board fails.
Task 4 puts `$$` on the left of an assignment, has to free the far end first, and has to leave a free line alone, or it stops with `Null string in illegal context`.
The given section calls the function twice for the same subscriber, so that the missing guard shows in the tests of task 4 and not one task later.
Task 5 hangs up for both ends of one call.

The names of the subscribers are variables of the solution, so they were chosen to differ from every name that the tests and the stub use.
