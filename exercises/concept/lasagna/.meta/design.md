# Design

## Goal

The goal of this exercise is to let the student write their first SNOBOL4 statements with as little friction as possible.

## Learning objectives

- Know that a statement must not start in the first column, and that a `*` there makes a comment.
- Know how to assign a value to a variable, and how to use the variable afterwards.
- Know how to write an integer and a string, and which quotes a string with an apostrophe needs.
- Know how to use `+`, `-`, and `*` on integers, with a blank on each side.
- Know how to join values by writing them side by side.
- Know that a number in a concatenation becomes a string, and that arithmetic is done before concatenation.
- Recognize a label and a goto.
- Know how a solution on this track gets its data (`input.` variables) and gives its answer (`result`).

## Out of scope

- Success and failure, and conditional gotos.
- Integer division, remainders, and real numbers.
- String functions.
- Pattern matching.
- Reading from `INPUT`.

## Concepts

The Concepts this exercise unlocks are:

- `basics`: know the layout of a line; know how to assign to a variable; know how to write integers and strings; know how to do arithmetic and how to concatenate.

## Prerequisites

There are no prerequisites.

## The stub

The stub holds the goto `:($property)` and a label for each task, which the student only has to recognize.
Every later concept exercise is laid out in the same way, so the student meets this layout once.

Task 1 is one assignment above `:($property)`, to the variable `oven_minutes`, and the section of task 1 is given complete.
So the first thing the student writes is the plainest statement there is, the student sees one finished section before writing one, and tasks 2 and 5 use a variable and do not repeat the number.
The name is given because the name a student would choose, `expected`, belongs to the tests: a solution that assigns to it fails with right answers.

## The tasks

Tasks 1 to 4 are those of the exercise this one is forked from.
Task 5 was added for concatenation.
Its message holds an apostrophe, so that one task asks for something the introduction says in a sentence and does not show: a string between double quotes.
