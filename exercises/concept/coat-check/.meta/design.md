# Design

## Goal

The goal of this exercise is to teach the student how to use arrays in SNOBOL4.

## Learning objectives

- Know how to make an array with `ARRAY`.
- Know how to read and to assign an element, with a number that comes out of the data.
- Know that a reference beyond the ends of an array fails, for a fetch and for an assignment, and how that ends a loop.
- Know that only the reference may fail in the statement that ends such a loop.
- Know how to fill an array from a text with the loop that takes a string apart.
- Know that an array is shared, not copied, when it is passed to a function.

## Out of scope

- Arrays with other bounds or more dimensions, a first value for every element, `PROTOTYPE`, and `COPY`, which the concept's about page describes.

## Concepts

The Concepts this exercise unlocks are:

- `arrays`: know how to make an array, reach its elements, loop over it, and hand it to a function.

## Prerequisites

- `functions`: know how to complete a function with local variables, and how to fail with `FRETURN`.
  With it come `loops`, and `replacement` for the loop that takes `input.rack` apart.

## The story

A rack of numbered hooks is an array as people know it: the ticket is the number in the brackets, a ticket with a number that the rack does not have is a reference beyond the end, and an empty hook is the null string.
The elements hold words.
This exercise replaces `bird-watcher`, whose elements were counts and whose stub made the array.

## The stub

The stub hands over nothing that takes a string apart.
The student makes the array and fills it in the upper part of the stub, which runs at the start of every test.
The functions `listing` and `hang` are given as skeletons, so that the stub runs before their bodies are written, and the sections that call them are given, because the tests can only compare `result`.

No task is a program of the introduction with other names.
The things of `input.rack` are written with the thing first and may be two words, so the pattern of the lesson does not fit, and what happens to a thing with the number 9 is left for the student to find out.
The things come out of order, so the list of task 2 cannot be read off the string.
Task 1 asks for the difference between a fetch that fails and a fetch that gives the null string.
Task 3 is three assignments to elements whose numbers come from the test, with an empty hook or a missing hook on either side: with an array the failures do the checking, and a rack that is kept as a string needs a case for each.
Task 4 leaves its loop in two ways, and stores into the array that it was handed: the section shows the change through the caller's variable.

No test expects 0 or the null string: an empty rack is not listed.
