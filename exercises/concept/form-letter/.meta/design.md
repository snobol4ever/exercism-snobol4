# Design

## Goal

The goal of this exercise is to teach the student how a SNOBOL4 program compiles and runs new code while it runs.

## Learning objectives

- Know `EVAL` for an expression that is held in a string, and that the expression sees the variables of the program.
- Know when `EVAL` fails: text that cannot be read, of which an operator without blanks is the common case, and an expression that fails when it is worked out.
- Know that a name that was never set is not a failure, and counts as nothing.
- Know that the new piece of a replacement statement can be the `EVAL` of what the pattern captured.
- Know `CODE` for statements, the layout of its string, the direct goto, and that the new code has to say where the program goes on.
- Know that the tests of the track run a solution in the same way.

## Out of scope

- A pattern from text, labels in compiled code, `CONVERT` to an expression, `&ERRTEXT`, and the risks of text from outside, which the concept's about page describes.
- Sums that give a real number: every test works with whole numbers, because the tests cannot compare reals.

## Concepts

The Concepts this exercise unlocks are:

- `run-time-compilation`: know how to evaluate an expression and how to compile and run statements that are held in a string.

## Prerequisites

- `replacement`: the second and the third task find a piece with a pattern and replace it.

## The story

A form letter with pieces in braces is a thing that people write, and the one who writes the pieces here is the one who wrote the program.
It replaces `fruit-stall`, in which a stallholder typed SNOBOL4 statements into a till.
The letter also puts a pattern, a capture and a replacement around `EVAL`, which is what a SNOBOL4 programmer does with it.

## The stub

The facts are set above the computed goto, so every test starts with the same family.

Every rule of the lesson that a test can see has one: a sum without blanks fails, a test that does not hold fails, a name that is spelled wrong counts as nothing, and a failure in the middle of a letter must not end the loop.
An error in a piece stops the program, which no test can ask for; two tests have a piece that divides behind a test of its own, for a family with children and for one without.

No task is a statement of the introduction with other names.
Task 2 starts from the introduction's replacement statement, which fails as a whole when `EVAL` fails, so the loop has to find, work out and replace in three statements.
Task 3 compiles a string that it was handed: the instructions say that it needs a blank in front, because a `CODE` that fails for that reason gives the same answer as a card that cannot be compiled.
It can end the compiled card with a goto to the section of task 2.

No test looks at a piece or a card after it has been compiled.
CSNOBOL4 2.3.3, which the track's own checks run on, turns the names in a compiled string into capitals, in the string itself; CSNOBOL4 2.3.5, which the website runs, does not.
