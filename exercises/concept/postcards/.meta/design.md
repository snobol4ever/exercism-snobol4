# Design

## Goal

The goal of this exercise is to teach the student the patterns that match characters by their kind: `ANY`, `NOTANY`, `SPAN`, and `BREAK`.

## Learning objectives

- Know that these functions take a set of characters, written as a string, and that sets are joined like strings.
- Know `ANY` and `NOTANY` for one character, and `SPAN` for a run.
- Know `BREAK`, that it stops in front of the character it looks for, and that its set may hold several characters.
- Know the keywords `&LCASE`, `&UCASE`, and `&DIGITS` as sets.
- Know how to take a line apart with `BREAK` and `SPAN`, and how to keep blanks out of a captured piece.

## Out of scope

- `BREAKX`, and that `SPAN` and `BREAK` never give back or go further, which the concept's about page describes.
- `ARB` and the other patterns that try again, which come in the `backtracking` concept.
- Replacement.

## Concepts

The Concepts this exercise unlocks are:

- `character-sets`: know how to match characters by the set they belong to.

## Prerequisites

- `capturing`: know how to capture what a pattern matched, and how a failed match leaves a default in place.
- `strings`: know the keywords `&UCASE`, `&LCASE`, and `&DIGITS`.

## The tasks

Every task takes a piece with one of the four functions; four return it, and two do something with it.

1. `ANY`, unpinned.
2. `NOTANY`, with a set joined from three keywords and a string.
3. `SPAN` with `&DIGITS`, and the captured number compared with `GE`. A number of three digits fails for `ANY`, and 7 and 8 stand on the two sides of the line.
4. `SPAN` for the blanks and a `BREAK` with three characters in its set; a comma inside the sentence fails for a `BREAK` that also stops at commas.
5. Two matches and a sentence made of their pieces: `BREAK` behind `POS(0)` and a string, and `ANY` with `SPAN` captured together and pinned with `RPOS(0)`. A reader of two words fails for a `SPAN` of letters; a last word `YouTube` fails without the blank in front of the name; without the parentheses only the small letters are captured.
6. This task asks for something that is not on the page: four set patterns in a row, `BREAK(marks) ANY(marks) SPAN(' ') BREAK(marks)`, of which only the last is captured. The introduction shows `BREAK` followed by a string that takes the character it stopped at; here the character is one of three, so `ANY` has to take it. One card has three blanks behind its first mark.

## The tests

Variables keep their values from one test to the next.
In every task the second test expects the default, so a section that does not assign its default first is caught.
The sections of the stub are empty, and no expected value is `0` or the null string, so an untouched stub passes no test.

## The story

The story and the cards were written for this track.
A postcard is prose, not a record: its pieces are told apart by commas, sentence marks, blanks, capitals, and digits, which is what sets of characters are for.
It replaces word-judge, whose answers were all yes or no.
