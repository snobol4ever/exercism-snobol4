# Design

## Goal

The goal of this exercise is to teach the student how SNOBOL4 programs work with values that may be missing, which are null strings.

## Learning objectives

- Know that a missing value is the null string, and that it adds nothing to a concatenation.
- Know `IDENT` and `DIFFER` with one argument.
- Know the guarded assignment that gives a default.
- Know the guarded assignment that adds a piece only when it is there.
- Know that the null string is not the number 0 and not a blank.
- Know that a string which is built up needs the null string as its first value in every test.

## Out of scope

- The null string as a pattern, and the deleting of a part of a string, which the concept's about page describes.

## Concepts

The Concepts this exercise unlocks are:

- `null-string`: know where the null string comes from, how to test for it, and how to use it for defaults.

## Prerequisites

- `strings`: know concatenation, `REPLACE`, and `TRIM`.
- `gotos`: the introduction shows a test for the null string with a goto; no task needs one.

## The tasks

Tasks 1 to 3 are those of the exercise this one is forked from.
Two things were added so that the exercise cannot be passed with the predicates for numbers, or by copying the two statements of the introduction.
The badge with the number 0, in task 2, fails a solution that asks `NE(input.id, 0)` where `DIFFER(input.id)` is meant.
Task 4 is not on the page: the student has to see that a blank is not the null string, and reach for `TRIM`.

## The tests

Every test sets all three inputs, a missing one to the null string, because an input that a test leaves out keeps the value of the test before it.
The cases are ordered so that a variable which is not given a first value is caught: a badge without a number follows one with a number, and a badge with a department follows the owner's.
