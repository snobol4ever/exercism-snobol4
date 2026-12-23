# Design

## Goal

The goal of this exercise is to teach the student the patterns that depend on backtracking: `ARB`, `ARBNO`, and `BAL`.

## Learning objectives

- Know that the scanner goes back to try another way when it gets stuck.
- Know `ARBNO` for any number of repetitions of a pattern.
- Know `ARB` for whatever lies between two things, and that it takes as little as it can.
- Know how to make `ARB` take more, by saying what must follow.
- Know `BAL` for text with balanced parentheses.

## Out of scope

- `FAIL`, `BREAKX`, `FENCE`, `ABORT`, and the quick scan mode, which the concept's about page describes.
- Recursive patterns, which are the next concept.
- A note with no character in it, `()`, which `BAL` does not match.

## Concepts

The Concepts this exercise unlocks are:

- `backtracking`: know how the scanner backs up, and the patterns that rely on it.

## Prerequisites

- `character-sets`: know `BREAK` and `SPAN`, which `ARB` and `BAL` are measured against; it brings `capturing`, `pattern-matching` and `strings` with it.

The introduction, the tasks and the hints use no pattern of `cursor-positions`; the about page uses `@OUTPUT` once, with a link.

## The tasks

Four of the five tasks return what the pattern found.
Tasks 2, 3 and 5 answer `none` when there is nothing to find, so that a solution has to give `result` a value before the match; the cases are in an order that catches a solution which does not.
In task 3 the stretch ends with a double jump, so `BREAK('j')` is no way round `ARB`: the first jump that it stops at may be a single one.
Task 4 is not on the page of the introduction: the first place at which `ARB` could stop is the wrong one, and the student has to describe what follows the last jump, with the `ARBNO` of task 1.
Task 5 puts a word in front of the `BAL` of the introduction. Its last case has a note that is never closed, so that a solution with `BREAK(')')` fails, and the student finds out what `BAL` does with a parenthesis that has no partner.

## The data

A round is written in whole words, so that the student can read it and see the answer before running the tests.
