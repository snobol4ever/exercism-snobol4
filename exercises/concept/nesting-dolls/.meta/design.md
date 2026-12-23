# Design

## Goal

The goal of this exercise is to teach the student deferred evaluation in patterns.

## Learning objectives

- Know that a pattern is built from the values its parts have at that moment.
- Know that `*` puts the evaluation off until the scanner reaches that part.
- Know how to write a pattern that contains itself, and what it is for.
- Know what a capture inside such a pattern keeps.
- Know how to use a deferred pattern inside `ARBNO`.
- Know how to use a value that the same match assigned with `$`.
- Know when a match needs `&FULLSCAN = 1`, and what that costs.

## Out of scope

- Tests inside patterns, such as `*EQ(SIZE(try), 5)`, and functions of one's own in patterns, which the concept's about page explains.
- `EVAL` and the `EXPRESSION` data type.

## Concepts

The Concepts this exercise unlocks are:

- `deferred-evaluation`: know the `*` operator in patterns, recursive patterns, and deferred variables.

## Prerequisites

- `backtracking`: know `ARBNO` and how the scanner backs up; it brings the character sets, capturing (`.` and `$`) and pattern matching with it.

The introduction, the tasks and the hints use nothing of `cursor-positions`, `replacement`, `loops` or `functions`; the about page uses `@`, the loop that takes a string apart and `DEFINE` in three examples, each with a link.

## The tasks

The dolls are written with square brackets and carry names, so that neither `BAL` nor a count of characters can stand in for a pattern that contains itself: in every task the answer depends on the nesting.
The introduction shows its patterns on other things than dolls (a word written twice, a ring in boxes, a family tree), so every task asks for a pattern that is not on the page, and task 4 joins the patterns of tasks 2 and 3.
Three of the four tasks return a name.
Tasks 1 and 4 need `.` and not `$` for the name, because cases with nothing to find come behind cases with a find.
Task 3 uses a value that the same match assigns. One case ("twins behind a doll with a long name") fails in quick scan mode and passes with `&FULLSCAN = 1`: it is there so that the rule of the introduction is used once.

A correct pattern in which the starred part can match without taking a character, such as `inner = '[' name *inner ']' | ''`, fails the deeper cases of task 1 in quick scan mode and passes with `&FULLSCAN = 1`.
The introduction gives the rule, and the general hints point to it.

## The story

The story was written for this track.
Nesting dolls are the plainest example of a thing that holds a smaller thing of its own kind, which is what a recursive pattern describes.
