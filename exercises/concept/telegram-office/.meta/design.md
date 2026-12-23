# Design

## Goal

The goal of this exercise is to give the student their first pattern matches.

## Learning objectives

- Know the pattern match statement, and how a goto turns its success or failure into an answer.
- Know that a string is a pattern, and that the scanner finds it anywhere in the subject, also inside a longer word.
- Know how to write alternatives with `|`.
- Know how to concatenate patterns, and that concatenation is done before `|`.
- Know how to keep a pattern in a variable and use it more than once.
- Know how to pin a match to the start with `POS(0)` and to the end with `RPOS(0)`, and that both are patterns like any other.

## Out of scope

- Getting the matched text out of the subject, which comes in the `capturing` concept.
- Patterns that match kinds of characters (`ANY`, `SPAN`, `BREAK`), which come in the `character-sets` concept.
- Replacement.

## Concepts

The Concepts this exercise unlocks are:

- `pattern-matching`: know the match statement, alternation, concatenation, patterns in variables, `POS(0)`, and `RPOS(0)`.

## Prerequisites

- `gotos`: know how to act on the success or failure of a statement.

Nothing of the `strings` concept is used: no string function and no keyword.

## The tasks

The tasks follow the order of the introduction: alternatives, concatenation with alternatives in parentheses, a pattern in a variable, the two pins, both pins.
In every task a pattern is the plain way: task 5 has three alternatives, so that three comparisons with `IDENT` are the longer road.

Task 4 is not a question: two matches in a row sort the telegrams three ways, with `POS(0)` in the first and `RPOS(0)` in the second.

Task 6 asks for something that is not on the page.
`POS(0)` and `RPOS(0)` are shown at the ends of a pattern only, and here each has to be an alternative to a blank: `(POS(0) | ' ') 'ILL' (' ' | RPOS(0))`.
A second solution joins a blank to each end of the telegram, which needs the rule that a subject of several pieces stands in parentheses: `(' ' input.telegram ' ') ? ' ILL '`.

## The answers

The student cannot capture yet, so the answers are words that the section chooses: `yes` or `no`, and the name of a tray.
The sections of the stub are empty, so an untouched stub passes no test.
The three statements of a yes-or-no answer stand in the comment at the top of the stub, because a match in parentheses is not a guard, which is what the two lessons before would lead a student to try.
Within each task a test that expects `no` follows one that expects `yes`, so a section that forgets to answer `no` first is caught: `result` keeps its value from one test to the next.

## The story

The story was written for this track.
Telegrams are in capital letters and have one fixed word, `STOP`, which makes them a natural subject for patterns built from literal strings.
The words that hide in other words (`ILL` in `WILL`, a day in `BIRTHDAY`) are what the lesson's `hop` in `grasshopper` is about.
