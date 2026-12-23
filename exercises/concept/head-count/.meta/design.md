# Design

## Goal

The goal of this exercise is to teach the student how to define and call functions in SNOBOL4, with bodies that match and replace.

## Learning objectives

- Know how to define a function with `DEFINE` and a prototype string.
- Know why the definition jumps over the function's body, and what `Return from level zero` means.
- Know how a function gives back a value, and how to leave it with `RETURN`.
- Know how to make a function fail with `FRETURN`, and that a match that fails is the usual reason.
- Know how a caller uses the failure of a function.
- Know how to declare local variables, and why.
- Know that a function may call the other functions of the program.

## Out of scope

- Recursion, `APPLY`, and `NRETURN`, which the concept's about page describes.
- The second argument of `DEFINE`, the entry label.
- Arguments that are left out.

## Concepts

The Concepts this exercise unlocks are:

- `functions`: know how to define a function, return a value, fail, and use local variables.

## Prerequisites

- `replacement`: know the replacement statement, the loop that replaces every match, and the loop that takes a string apart.
  With it come the pattern concepts before it, `loops`, and `null-string`.

## The story

The story was written for this track, and it replaces `lasagna-master`, whose four functions could be written in any language.
Every body here is a match or a replacement.
In task 1 each rule is a replacement that fails when the rule does not apply.
In task 2 the match is the test and the capture is the value, so `FRETURN` is where a failed match leads.
In task 3 a caller acts on that failure.
Task 5 is not on the page of the introduction: it puts the two loops of the `replacement` concept into one function and calls the functions of the other tasks.

One test of task 2, one of task 3 and two of task 5 have a name that is the end of another name (`mouse` in `dormouse`, `ox` in `fox`).
The pattern concepts made a theme of words inside words, and a solution that forgets it fails these tests.

## The stub

The first function is laid out in the stub as a model.
The other three are left to the student, so their tests end with an error until the functions exist.
The lower part of the stub calls the functions: the tests of this track can only set variables and read `result`, so the calls have to be in the solution file.
The call of `odd_plural` there shows how a caller keeps a value of its own when the function fails.

## The local variables

Task 5 names its two local variables, `kind` and `number`.
The lower part of the stub gives the program's variables of those names a value before it calls `tally`, and puts a complaint in `result` when the call has changed one of them.
So a `tally` that uses those names without making them local fails all its tests.
A solution that uses other names escapes the check: the tests cannot see whether a variable is local.

The lesson's model functions `count` and `points` find whole words only, with a blank or a comma on each side, and tasks 2 and 5 need the same care.
