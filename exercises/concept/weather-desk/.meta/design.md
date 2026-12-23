# Design

## Goal

The goal of this exercise is to teach the student how to get the matched pieces out of a pattern match.

## Learning objectives

- Know how to capture what a pattern matched with conditional assignment, `pattern . variable`.
- Know that a capture behind alternatives tells which of them matched, and that the `.` belongs to one pattern, so that a group needs parentheses.
- Know that the scanner finds the leftmost match, and that of two alternatives at one start the one written first is found.
- Know the pattern `REM`.
- Know that a match that fails assigns nothing, and how to use that for a default.
- Know immediate assignment, `pattern $ variable`, and that its value stays when the match fails.

## Out of scope

- `SPAN`, `BREAK`, `ANY`, and `NOTANY`, which come in the `character-sets` concept: every pattern here is built from strings, alternatives, concatenation, `POS(0)`, `RPOS(0)`, and `REM`.
- The cursor operator `@`, which the concept's about page names.
- Replacement.

## Concepts

The Concepts this exercise unlocks are:

- `capturing`: know how to capture pieces of the subject with conditional and with immediate assignment.

## Prerequisites

- `pattern-matching`: know the match statement, alternatives, concatenation, and `RPOS(0)`.

Nothing of the `strings` concept is used.

## The tasks

Every task returns what was found, and none can be answered by the success of a match alone.

1. One capture behind alternatives, and a default. The test `wind and rain on the coast` expects `wind`: the place in the subject decides, not the order in the pattern.
2. `REM` with a capture.
3. Two captures in one pattern. In `wind and rain in the west` the scanner has to give up `wind` and go on to `rain`.
4. The order of alternatives of which one is the beginning of another.
5. Immediate assignment. This task asks for something that is not on the page: the introduction shows that `$` assigns in attempts that fail, and the student has to turn that into a way of finding the last occurrence, with `RPOS(0)` behind the alternatives so that the attempts fail: `(...) $ result RPOS(0)`. With `.` in place of `$` the tests fail. A string that no report holds does not work behind the alternatives, because the scanner does not try a word when too little of the subject is left for the word and the string; the introduction says so, and three tests end with a weather word.

## The tests

Variables keep their values from one test to the next.
In every task a test that expects the default follows a test that expects a catch, so a section that does not assign its default first is caught.
The sections of the stub are empty, and every expected value is a word, so an untouched stub passes no test.

## The story

The story and the reports were written for this track.
The reports are plain phrases, so the student sees the answer before running the tests.
Weather words hide in other words as the lesson's `hop` hides in `grasshopper` (`storm` in `snowstorm`), which is what task 4 is about.
