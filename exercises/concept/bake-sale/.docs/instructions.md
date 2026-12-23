# Instructions

The school fair is over, the cake stall is sold out, and the money box is heavy.
In this exercise you are going to write some code for the stall.

Each time a cake is sold, the children at the stall write down what kind it was.
At the end of the day the list is a long row of words, and somebody has to make sense of it.

The tests hand the list to your solution as one string, in the variable `input.sales`, with semicolons between the sales.

```text
bun;scone;bun;pie;bun;scone
```

## 1. Count the sales

Every task needs to know how many cakes of each kind were sold, so count them first.
In the upper part of the stub, above the goto that leads to the tasks, make a table in the variable `tally`, and fill it so that it holds, for each kind of cake on the list, the number sold.

Then, in the section `sold`, the variable `input.cake` holds a kind of cake.
Assign to `result` that kind, a colon, a blank, and the number of cakes of that kind that were sold, which is `0` for a kind that is not on the list.

| `input.sales` | `input.cake` | `result` |
| --- | --- | --- |
| `bun;scone;bun;pie;bun;scone` | `bun` | `bun: 3` |
| `bun;scone;bun;pie;bun;scone` | `tart` | `tart: 0` |

## 2. Find the best seller and the slowest

In the section `best_and_worst`, assign to `result` the kind of cake that sold the most, a blank, and its number; then a semicolon; then the kind that sold the least, a blank, and its number.
In the lists of the tests, no two kinds share the first place or the last.

| `input.sales` | `result` |
| --- | --- |
| `bun;scone;bun;pie;bun;scone` | `bun 3;pie 1` |

## 3. Write the summary for the notice board

In the section `summary`, assign to `result` a list of the kinds in alphabetical order, each followed by a blank and the number sold, with semicolons between them.

| `input.sales` | `result` |
| --- | --- |
| `bun;scone;bun;pie;bun;scone` | `bun 3;pie 1;scone 2` |

## 4. Count the money

The teacher brings the price list: each kind of cake, a blank, and its price in cents, again with semicolons between them.
It names every kind that was on the stall, also the kinds that nobody bought, in no particular order.

```text
bun 2;scone 3;pie 5;tart 4;flan 6
```

In the section `takings`, the variable `input.prices` holds the price list.
Assign to `result` the money that the sales of the day brought in.

| `input.sales` | `input.prices` | `result` |
| --- | --- | --- |
| `bun;scone;bun;pie;bun;scone` | `bun 2;scone 3;pie 5;tart 4;flan 6` | `17` |

## 5. See what was left over

In the section `unsold`, assign to `result` the kinds of the price list of which not one was sold, in alphabetical order, with semicolons between them.
When every kind was bought, assign the word `none`.

| `input.sales` | `input.prices` | `result` |
| --- | --- | --- |
| `bun;scone;bun;pie;bun;scone` | `bun 2;scone 3;pie 5;tart 4;flan 6` | `flan;tart` |
