# Instructions

The chairs are out, the lamp is lit, and in an hour the first poem will be read.
In this exercise you are going to help the host of the poetry evening.

The poems that will be read tonight have been typed into files, one line of a poem to a line of its file.
Before the evening starts, the host wants to know a few things about each of them.
Two of the poems are in the folder of this exercise, in the files `garden.txt` and `kite.txt`.
This is the shorter one.

```text
High on the hill the kite flies free
Over the roofs and out to sea
Pull on the string and watch it climb
Still it is up at supper time
```

A longer poem has verses, with an empty line between one verse and the next.
The empty line is not a line of the poem.
Whoever typed the poems was not careful: a line may have blanks behind its last word, and they are not a part of the line either.

In every test, the variable `input.file` holds the name of the file with the poem.

## 1. Open the poem and count its lines

The tests run your solution from its first line for every test.
So the place to open the poem is the top of the solution, behind the statements that the stub has there already, and in front of the goto that leads to the tasks.
Open the file that `input.file` names on unit 20, with the variable `line` to read it: the tests look at both.

`INPUT` fails when there is no such file.
Give the statement a goto for that case.
For now it can lead to `done`, and task 6 gives it a better place to go.

Every task ends at the label `done`.
Close the file there and detach the variable, so that both are done on every way out of a task.
The section `tidy` of the stub is the tests' own: after some of the tasks they ask there whether the poem was put away.

Then, in the section `lines`, assign to `result` the number of lines of the poem.

| `input.file` | `result` |
| --- | --- |
| `kite.txt` | `4` |

## 2. Find a line by its number

The host calls for the lines of a poem by number.
The first line is line 1, and an empty line has no number.

In the section `line_number`, the variable `input.number` holds a number.
Assign to `result` the line with that number, or `no such line` when the poem is too short.

| `input.file` | `input.number` | `result` |
| --- | --- | --- |
| `kite.txt` | `3` | `Pull on the string and watch it climb` |
| `kite.txt` | `7` | `no such line` |

## 3. Spell the hidden word

The poets of this evening all play the same game: the first letters of the lines of a poem, read from the top down, spell a word.

In the section `hidden_word`, assign that word to `result`, in the capital letters with which the lines begin.

| `input.file` | `result` |
| --- | --- |
| `kite.txt` | `HOPS` |

## 4. Count a word

After a reading, somebody always asks how often the poem said a certain word.

In the section `count_word`, the variable `input.word` holds a word.
Assign to `result` the number of times that the word stands in the poem.
Capitals and small letters make no difference, but only a whole word counts: the `the` inside `they` does not.

| `input.file` | `input.word` | `result` |
| --- | --- | --- |
| `kite.txt` | `the` | `4` |
| `kite.txt` | `still` | `1` |

## 5. List the rhymes

For each poem the host prints a card with its rhymes: the last word of every line, from the first line to the last, with one blank between them.

In the section `rhymes`, assign that list to `result`.

| `input.file` | `result` |
| --- | --- |
| `kite.txt` | `free sea climb time` |

## 6. Turn away a poem that is not there

Now and then the host asks for a poem that nobody has typed.
When the file that `input.file` names cannot be opened, assign `no such poem` to `result`, whatever the task is.
The goto of task 1 now needs a statement of its own to go to.

| `input.file` | `result` |
| --- | --- |
| `nowhere.txt` | `no such poem` |
