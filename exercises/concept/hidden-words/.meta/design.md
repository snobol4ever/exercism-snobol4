# Design

## Goal

The goal of this exercise is to teach the student the patterns that work with the cursor: `@`, `LEN`, `TAB`, and `REM`, pinned with `POS(0)` where they have to be.

## Learning objectives

- Know `@` for asking where the cursor is, and that the cursor counts from 0.
- Know that a number which `@` has found can be the number of a `LEN` or a `TAB`.
- Know `LEN` for a number of characters between two things that are known, and that the scanner tries start after start until such a piece fits.
- Know `TAB` for moving the cursor to a place, from wherever a pattern in front of it has left the cursor.
- Know that the number of these patterns can be a variable or a sum.

## Out of scope

- `RTAB`, and `POS` and `RPOS` with numbers other than 0, which the concept's about page describes.
- A hidden word that starts the long word (task 2 would answer with the null string).

## Concepts

The Concepts this exercise unlocks are:

- `cursor-positions`: know how to match by position and by count.

## Prerequisites

- `character-sets`: know `BREAK` and `SPAN`; it brings `capturing`, `pattern-matching` and `strings` (`TRIM`) with it.

Nothing else is used: the sums are `start + 1` and `input.count - 2`, which `basics` teaches.

## The tasks

The student knows `SUBSTR` and `SIZE`, so every task is one that those two do badly or not at all: the place has to be found by a pattern (tasks 1 and 2), a count stands between two letters that are known and the scanner has to try several starts (task 3), and a line is cut at a comma and then at a column, with fields that have blanks inside (task 4).
Three of the four tasks return what was found, and the fourth a place.
Task 2 is not on the page of the introduction: it uses the number that `@` found as the number of a `LEN`.
The cases of each task are in an order in which a solution that leaves `result` as the test before left it is caught.
In the second line of task 4 one blank only stands between the town and the prize, so that the line cannot be cut at two blanks.

## The data

Every input is an ordinary English word, or a line of ordinary names, so that the student can see the answer before running the tests.
The words in the tables of the instructions are not the words of the lesson's examples.
