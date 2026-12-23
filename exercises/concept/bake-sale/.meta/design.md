# Design

## Goal

The goal of this exercise is to teach the student how to use tables in SNOBOL4.

## Learning objectives

- Know how to make a table with `TABLE`.
- Know how to store and fetch a value by a key that comes out of the data.
- Know that a missing key gives the null string, how to count with that, and how to ask whether a key has a value.
- Know how to go through a table with `SORT`, and that the result has a column of keys and a column of values.
- Know `RSORT`, and sorting by value.
- Know that `SORT` fails for a table without keys, and that the statement then needs a goto.

## Out of scope

- `CONVERT(table, 'ARRAY')`, key types, taking an entry out, and copying a table, which the concept's about page describes.

## Concepts

The Concepts this exercise unlocks are:

- `tables`: know how to make a table, count with it, look words up in it, and go through its entries.

## Prerequisites

- `arrays`: know how to reach the elements of an array and how a missing element ends a loop.
  With it comes `replacement`, for the loop that takes a string apart, which the student writes three times here.

## The stub

The stub hands over nothing: no table, and no function that takes the list apart.
The counting is done once, above the computed goto, because every task starts from the same table, and that part of the stub runs at the start of every test.

Task 1 is the counting loop of the introduction, and task 3 its `SORT` loop: they are the base.
The other tasks ask for something that the introduction does not show.
Task 2 has to find out which sort puts the smallest value in the first row; the introduction only names `RSORT` and the second argument.
Task 4 multiplies a price that came out of a match with a count that is looked up by the kind beside it.
Task 5 needs the kinds in alphabetical order, and the natural way, a table of the kinds that were left over, runs into `SORT` of an empty table on the day when every kind was bought.
The introduction says that `SORT` then fails and that the variable keeps the rows of the test before; the last test of the task is that day.

No test expects 0 or the null string: task 1 returns the kind with its number, and task 5 returns `none`.
