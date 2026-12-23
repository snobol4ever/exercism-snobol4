# Design

## Goal

The goal of this exercise is to teach the student how SNOBOL4 chooses between stretches of program with labels and gotos.

## Learning objectives

- Know how to label a line.
- Know the gotos `:(label)`, `:S(label)`, `:F(label)`, and `:S(a)F(b)`.
- Know that a statement without a goto, or whose goto does not apply, is followed by the next line.
- Know that a label does not stop the program, so a path must end with a goto of its own.
- Know that any statement can carry the goto, a guarded assignment among them.
- Know how to choose between two paths and among several, and how to let paths meet.

## Out of scope

- Loops, which have a concept of their own.
- The computed goto, which the about page describes and the `indirection` concept explains.

## Concepts

The Concepts this exercise unlocks are:

- `gotos`: know how to label a line; know the forms of the goto; know how to choose between stretches of program.

## Prerequisites

- `success-and-failure`: know what a predicate is, what a guard is, and that a statement succeeds or fails.

## Why the statements are given

A guard can choose any value, so a task that asks for one value can always be solved with the concept before this one, and usually in fewer statements.
A goto is the better tool when a choice decides which statements run, and when a way is several statements long.
So this exercise hands the student the stretches of program, two statements a place, and asks for the routing.
Adding a guard to every statement would also pass the tests, but it takes more work than a test and two gotos, and the "any other" ways would need the opposite of every test.
The tests see only `result` and cannot check how the choice was made.

Task 3 has a statement that does work and steers at once (the ferryman's 2 coins).
Task 4 is not on the page of the introduction: the student writes the two ways as well as the routing, and its test has two predicates in parentheses.
Every section starts its count with `input.minutes`, so that no answer can be copied out of the instructions as a whole.

## The story

The story was written for this track.
The lesson's own examples are a game of hopscotch, so that no example gives a task away.
An untouched stub passes no test: every walk then goes along all the ways at once.
