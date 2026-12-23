# Instructions

Cleo's little brother has a box of wooden blocks and one plan: stairs, as high as the blocks will go.
In this exercise you are going to write some code for him.

The stairs are built from left to right.
The first step is one block high, the second step is two blocks high, and so on: each step is a column that is one block higher than the one before it.
Stairs of three steps look like this from the side.

```text
    #
  # #
# # #
```

Each task needs a loop.
The variables of your solution keep their values from one test to the next, so begin each section by giving your variables their first values.
The loops of the three sections are in one file, so give the labels of each section names that no other section has.

## 1. Draw the stairs

The child wants a picture of the stairs for the lid of the block box.
The lid is long and narrow, so the picture shows each step lying down, as a row of `#` characters: one `#` for each block of the step, and one blank between two steps.

In the section `picture`, the variable `input.steps` holds the number of steps, which is 1 or more.
Assign the picture to `result`.

| `input.steps` | `result` |
| --- | --- |
| `1` | `#` |
| `3` | `# ## ###` |

## 2. Find the tallest stairs that a pile of blocks can build

In the section `tallest_stairs`, `input.blocks` holds the number of blocks in the pile, and the pile may be empty.
A step that cannot be finished does not count, so some blocks may be left over.
Assign to `result` the largest number of steps that can be built, and the number of blocks that are left over, in a line like those of the table.

| `input.blocks` | `result` |
| --- | --- |
| `6` | `steps: 3, left over: 0` |
| `9` | `steps: 3, left over: 3` |
| `10` | `steps: 4, left over: 0` |
| `0` | `steps: 0, left over: 0` |

## 3. Count the blocks in a picture

Other children have drawn pictures of their own, and not all of them are stairs.
The child wants to know how many blocks each picture needs.

In the section `count_blocks`, `input.picture` holds a picture, drawn as in task 1.
Assign to `result` the number of blocks in it, which is the number of `#` characters.

| `input.picture` | `result` |
| --- | --- |
| `# ## ###` | `6` |
| `### ### ###` | `9` |
