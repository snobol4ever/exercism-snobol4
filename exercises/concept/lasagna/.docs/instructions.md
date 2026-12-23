# Instructions

Your friends are coming to dinner, and you have promised them the lasagna from your favorite cookbook.
In this exercise you are going to write some code that keeps the time for you while you cook.

You have five tasks, all about the time the cooking takes.

The stub has one section for each task.
A section starts with a label, and under the label is a statement that assigns to `result`.
Complete the statements, and leave the labels and the gotos as they are.

## 1. Define the expected oven time in minutes

According to the cookbook, the lasagna should be in the oven for 40 minutes.
The first statement of the stub gives a value to the variable `oven_minutes`: complete it with that number.

That statement stands above `:($property)`, so it runs for every test, and every section can use `oven_minutes`.
The section `expected_minutes` is complete already: it hands the value to the tests.

| `result` |
| --- |
| `40` |

## 2. Calculate the remaining oven time in minutes

In the section `remaining_minutes`, the variable `input.minutes` holds the number of minutes the lasagna has been in the oven.
Assign to `result` the number of minutes it still has to stay there.

| `input.minutes` | `result` |
| --- | --- |
| `25` | `15` |

## 3. Calculate the preparation time in minutes

In the section `preparation_minutes`, the variable `input.layers` holds the number of layers you added to the lasagna.
Each layer takes you 2 minutes to prepare.
Assign to `result` the number of minutes you spent preparing.

| `input.layers` | `result` |
| --- | --- |
| `3` | `6` |

## 4. Calculate the total working time in minutes

In the section `total_minutes`, `input.layers` holds the number of layers, and `input.minutes` the number of minutes the lasagna has been in the oven.
Assign to `result` the number of minutes you have worked on the lasagna so far: the preparation time and the time in the oven together.

| `input.layers` | `input.minutes` | `result` |
| --- | --- | --- |
| `3` | `20` | `26` |

## 5. Write the message for the oven's display

In the section `display`, `input.minutes` again holds the number of minutes the lasagna has been in the oven.
Assign to `result` the message that the oven shows: the words `Dinner's ready in`, the remaining oven time, and the word `minutes`, with one blank between them.

| `input.minutes` | `result` |
| --- | --- |
| `25` | `Dinner's ready in 15 minutes` |
