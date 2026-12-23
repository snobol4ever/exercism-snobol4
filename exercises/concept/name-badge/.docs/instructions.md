# Instructions

The chalk factory at the edge of town has a new gate, and from Monday nobody gets through it without a badge.
In this exercise you are going to write the name badges of the people who work there.

Everybody has a name, and most people have a number and a department as well.
A badge has the number in square brackets, then the name, and then the department in capital letters, with ` - ` between them.

```text
[67] - Katherine Williams - STRATEGIC COMMUNICATION
```

The tests put the three pieces in `input.id`, `input.name`, and `input.department`.
A piece that somebody does not have is the null string.

All four tasks are done in the one section of the stub, `badge`, and the badge goes in `result`.
The same statements are run for one badge after another, and your variables keep what the badge before left in them.

## 1. Write a badge

Assign the badge to `result`.

| `input.id` | `input.name` | `input.department` | `result` |
| --- | --- | --- | --- |
| `67` | `Katherine Williams` | `Strategic Communication` | `[67] - Katherine Williams - STRATEGIC COMMUNICATION` |

## 2. Write a badge for somebody new

People who have just started do not have a number yet.
When `input.id` is the null string, leave the number out, with its brackets and the ` - ` after it.

The first badge that the factory ever made has the number 0, and a 0 is a number like any other.

| `input.id` | `input.name` | `input.department` | `result` |
| --- | --- | --- | --- |
| | `Robert Johnson` | `Procurement` | `Robert Johnson - PROCUREMENT` |
| `0` | `Olive Stone` | `Board` | `[0] - Olive Stone - BOARD` |

## 3. Write a badge for the owner

The owner of the factory wears a badge too, and does not belong to a department.
When `input.department` is the null string, put `OWNER` in its place.
The owner may be new as well, and have no number.

| `input.id` | `input.name` | `input.department` | `result` |
| --- | --- | --- | --- |
| `204` | `Rachel Miller` | | `[204] - Rachel Miller - OWNER` |
| | `Rachel Miller` | | `Rachel Miller - OWNER` |

## 4. Write a badge from a careless form

Some forms were filled in carelessly, with blanks behind the department, or with nothing but blanks where the department should be.
Blanks behind a department do not belong to it, and a department of nothing but blanks is no department.

| `input.id` | `input.name` | `input.department` | `result` |
| --- | --- | --- | --- |
| `8` | `Lee Wong` | `Paint` followed by two blanks | `[8] - Lee Wong - PAINT` |
| `31` | `Nora Quinn` | three blanks | `[31] - Nora Quinn - OWNER` |
