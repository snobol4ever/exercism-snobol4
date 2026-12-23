# Design

## Goal

The goal of this exercise is to teach the student the replacement statement, and the loop that takes a string apart with it.

## Learning objectives

- Know the statement `subject ? pattern = value`, and that its subject is a variable.
- Know that it replaces the first match only, and fails when there is none.
- Know how to delete a piece of a string with nothing behind the `=`.
- Know how to replace every match with a loop, and which loops of that kind never end.
- Know that everything the pattern matched is replaced, and that the new piece can use what the pattern captured.
- Know the loop that takes the pieces off the front of a string one by one.

## Out of scope

- A pattern that takes no characters, as a way of putting something in, which the concept's about page describes.
- `ARBNO` and other ways of matching every occurrence in one match.
- Functions: each repair is a section of the stub, not a function.

## Concepts

The Concepts this exercise unlocks are:

- `replacement`: know how to replace and delete pieces of a string with a pattern match, and how to take a string apart.

## Prerequisites

- `character-sets`: know `SPAN`, `BREAK`, `ANY`, and the keywords that hold sets; through it, `capturing` and `pattern-matching`.
- `loops`: know the loop of one statement, and that a loop sets its variables before it starts.

## The tasks

Every task returns what the repair produced, or what was found.
None can be done with `REPLACE`, which swaps one character for one character.

1. The warm-up: a loop whose new piece is longer than the piece it replaces.
2. A loop, and the trap of the lesson: replacing `SPAN(' ')` by one blank never ends, because the new blank matches again. The pattern has to be a blank with more blanks behind it.
3. A deletion with a neighbor that has to be put back: the blanks are found by the mark behind them, and the mark is part of what is replaced.
4. A capture used in the new piece, and two neighbors to put back. The front of the line needs a statement of its own, which the lesson does not show.
5. This task asks for something that is not on the page: the loop that takes a string apart, with the word of the round before kept in a variable and compared with `IDENT`. The lesson prints the pieces and counts them; here the loop has to remember one.

Every section but one has a loop, so the stub and the hints say that each loop needs a label of its own and that `done` belongs to the stub.

## The tests

Variables keep their values from one test to the next.
In task 5 a line that starts with the last word of the line before catches a solution that does not clear its variable for the word of the round before, and a line whose last word is doubled catches one that does not join a blank to the end.
In task 4 the line `see p.t.o. it purred.` catches a solution that makes a capital behind a period with no blank after it.
The sections of the stub are empty, and no expected value is `0` or the null string, so an untouched stub passes no test.

## The story

The story and the lines were written for this track.
It replaces squeaky-clean, which worked on the names of a programmer's tools: a proofreader works on prose, which every reader can check at a glance.
