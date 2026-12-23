# Design

## Goal

The goal of this exercise is to teach the student that SNOBOL4 decides by success and failure, not by true and false.

## Learning objectives

- Know that a predicate succeeds or fails, and returns the null string when it succeeds.
- Know that a failure stops a statement before it assigns.
- Know how to guard a value with a predicate, and where the guard goes.
- Know how to say "and" (guards side by side), "or" (a statement for each test), and "not" (the opposite predicate).
- Know that `EQ` and its relatives compare numbers, and that `IDENT` and `LGT` compare strings.
- Know that a variable keeps its value when an assignment fails, so an answer needs a default.

## Out of scope

- Conditional gotos, which the `gotos` concept teaches: no task needs a goto.
- `~` and the group with commas, `(a, b)`, which the concept's about page describes.
- `IDENT` and `DIFFER` with one argument, which the `null-string` concept teaches.

## Concepts

The Concepts this exercise unlocks are:

- `success-and-failure`: know what a predicate is; know that a failure stops the statement; know how to guard a value and how to combine tests.

## Prerequisites

- `basics`: know how to write an assignment, and how values are joined.

## The story

The story was written for this track, and takes the place of Annalyn's Infiltration.
The inputs are ordinary values (a heat in degrees, a number of cups, a word, a name) and every answer is a word, so that a guard tests the thing itself and not a flag that stands for it.
What water does at 0 and at 100 degrees is known to everybody, so the student can check an answer without running anything.

Task 1 is a default with two guarded changes, task 2 is two guards side by side, task 3 is any of three tests, with numbers and a word among them, and task 5 guards with `LGT`.
Task 4 is not on the page of the introduction: the dial holds a number or a word, so the student has to find out which with `INTEGER` before comparing, and keep the heat in a variable of their own.
The dial has two words in the tests, `boil` and `max`, so that asking for one word with `IDENT` is not enough.

## The stub

Each section holds only its goto, on a line of its own, because every section needs more than one statement.
The empty stub leaves `result` null, and no test expects a number, so it passes no test.

## The tests

The cases of a task are ordered so that a solution without a default fails: an answer that needs the default follows one that does not.
A guard written with a blank behind the name of its predicate, or in front of the `=`, gives a string that no test expects.
In task 4, comparing before `INTEGER` has been asked is an error in the tests whose dial says a word.
In task 5, one pair of names begins alike and puts the longer name first, so that comparing first letters is not enough.
