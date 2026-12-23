# Design

## Goal

The goal of this exercise is to teach the student what an error is in SNOBOL4, when to ask before a calculation, and how a program survives an error.

## Learning objectives

- Know the difference between a failure and an error.
- Know to ask first, with a predicate such as `INTEGER`, where a question can be asked.
- Know that asking also finds what the interpreter would accept and the program should not.
- Know that `&ERRLIMIT` above 0 turns an error into a failure.
- Know `&ERRTYPE` and `&ERRTEXT`, and that `&ERRTYPE` is never cleared.
- Know to set `&ERRLIMIT` back to 0.

## Out of scope

- `SETEXIT` and error handlers, which the concept's about page describes.
- Real numbers as results: the tests cannot compare them, and the two versions of CSNOBOL4 print them differently.

## Concepts

The Concepts this exercise unlocks are:

- `errors`: know how to avoid an error by asking, how to turn an error into a failure, and how to find out what it was.

## Prerequisites

- `gotos`: the section branches on the operation and on failure.
- `numbers`: know integer arithmetic, `REMDR`, and `INTEGER`.

## The stub

The exercise has one property, `calculate`, and one section: the four tasks build one piece of code up step by step.

## Which tool where

The story is forked from C#, where an exception is the only tool.
In SNOBOL4 a question is the first tool, so the tasks were changed.

- Task 2 can only be done by asking: a number with a fraction causes no error, so a trap never sees it.
  A solution that traps the word and does not ask fails the two tests with a fraction.
- Task 3 asks for the trap by name and gives the reason: task 4 has errors that no question can foresee.
  The expected line is made of `&ERRTYPE` and `&ERRTEXT`.
- Task 4 is not on the page of the introduction: a remainder by zero and zero to a power below zero are errors that the student has not met, and the trap of task 3 catches them unchanged.
  Its tests have powers that are too large (`2 ^ 63`, `10 ^ 19`, `3 ^ 40`), beside `2 ^ 62`, which is not.
  A solution that asks about zeros and writes the error line out by hand stops with error 2 at the first of them.
  CSNOBOL4 catches a power that is too large only when the wrong result would be below zero; `2 ** 64` gives 0 and `10 ** 20` a wrong number, on 2.3.3 and on 2.3.5+ alike, so the tests keep to powers that are caught on both.

## The limit is looked at

Four tests come in at the label `limit_after`, which the stub has in front of `calculate`, and the given line under `done` joins `&ERRLIMIT` to their answer.
They expect `[limit 0]` after a calculation that was done, one that was refused, and one that ended in an error.
A solution that sets the limit once and never puts it back fails them.
An untouched stub fails them too, because the calculation is missing from the answer.

Five tests are a calculation after an error or after a refusal.
They fail for a solution that looks at `&ERRTYPE` after a calculation that had no error, because the keyword keeps its number from one test to the next.

The old second task, an operation that the calculator does not know, was dropped: it is neither an error nor a question about a number.
The tests use the six signs only.
