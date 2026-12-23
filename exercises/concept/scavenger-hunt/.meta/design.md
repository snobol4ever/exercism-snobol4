# Design

## Goal

The goal of this exercise is to teach the student how to define and use data types of their own in SNOBOL4.

## Learning objectives

- Know how to define a type with `DATA` and a prototype string.
- Know how to make a record, and how to read a field.
- Know how to change a field, with the field function on the left of an assignment.
- Know that a record is shared, not copied, when it is passed to a function.
- Know how to build a chain of records by putting each new record in front, and how to return a record from a function.
- Know how to follow the links of a chain to its end, with the test in front of the field function.

## Out of scope

- `COPY`, comparing records, trees, records in a table, and `DATATYPE`, which the concept's about page describes.

## Concepts

The Concepts this exercise unlocks are:

- `defined-data-types`: know how to define a type, make records, read and change their fields, and link them.

## Prerequisites

- `functions`: know how to define a function, return a value, and loop inside a body.
  With it comes `replacement`, for the loop that takes the string of places apart.

## The stub

The first function is laid out in the stub as a model.
The type and the other three functions are left to the student.

The lower part of the stub makes the cards and calls the functions: the tests of this track can only set variables and read `result`, and a record cannot be compared, so each call section turns the outcome into a string.
Its first statement asks, with the predicate `FUNCTION`, whether the type exists.
Until it does, each test prints `The data type clue is not defined yet.` and fails, where a call of `clue` would stop the run with `Undefined function or operation`.

The stub hands over nothing that takes a string apart or that builds or follows a chain.
The tests of task 4 look at the first card and at the second, so a trail whose cards are not linked fails there, and not one task later in a `trail` that is right.
Task 4 is the task that the introduction does not show as it stands: the building loop moves into a function, the function returns the record, and the hint of each new card is taken from a field of the card behind it.
A trail is laid from its far end, which is why a hunt is a natural story for a chain that grows at its front.

No test prints `DATATYPE` of a record or the record itself: both give the type's name in capitals when CSNOBOL4 folds case, and in small letters when it does not.
