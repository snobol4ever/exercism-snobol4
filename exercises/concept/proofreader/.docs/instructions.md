# Instructions

It is ten minutes to midnight, and at twelve the presses start.
In this exercise you are going to be the proofreader of a small newspaper.

The stories come in typed in a hurry, and before a line goes to the printer you put it right.

In every section, the variable `input.line` holds a line of a story.
The first four tasks each make one kind of repair, and want the repaired line in `result`.
A line that needs no repair is returned as it is.

## 1. Spell out the ampersand

The newspaper does not print `&`.
In the section `ampersands`, assign to `result` the line with every `&` replaced by `and`.

| `input.line` | `result` |
| --- | --- |
| `it purred & slept & dreamed.` | `it purred and slept and dreamed.` |

## 2. Make one blank of several

In the section `blanks`, assign to `result` the line with one blank in every place where it has two or more in a row.

| `input.line` | `result` |
| --- | --- |
| `the cat`, two blanks, `sat on`, three blanks, `the mat.` | `the cat sat on the mat.` |

## 3. Close up the marks

A period or a comma stands directly behind the word in front of it.
In the section `marks`, assign to `result` the line without the blanks that stand in front of a period or a comma.
Every other blank stays.

| `input.line` | `result` |
| --- | --- |
| `the cat sat , and it purred .` | `the cat sat, and it purred.` |

## 4. Start every sentence with a capital

In the section `capitals`, assign to `result` the line with a capital letter at the start of every sentence.
A sentence starts at the front of the line, and behind every period that is followed by a blank.
A sentence that does not start with a small letter stays as it is.
The lines of this task have no two blanks in a row.

| `input.line` | `result` |
| --- | --- |
| `the cat sat. it purred.` | `The cat sat. It purred.` |
| `9 cats sat. they purred.` | `9 cats sat. They purred.` |

## 5. Find the word that was typed twice

A word that stands twice in a row is the commonest slip of all.
In the section `doubled`, assign to `result` the first word of the line that is followed by the same word again, or `none` when the line has no such word.
The words of these lines are parted by single blanks, and the lines have no other marks in them.

| `input.line` | `result` |
| --- | --- |
| `the cat sat on on the mat` | `on` |
| `the cat sat on the mat` | `none` |
